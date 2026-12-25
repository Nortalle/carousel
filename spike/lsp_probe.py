"""T-10: drive the extension's bundled language server over stdio.

Sends initialize, opens planted.scad, then asks for diagnostics (published
by the server), completion at the start of a line, and document formatting.
Usage: python lsp_probe.py <server binary> <file.scad>
"""
import json, subprocess, sys, threading, queue, pathlib

server, path = sys.argv[1], pathlib.Path(sys.argv[2]).resolve()
p = subprocess.Popen([server, "--stdio"], stdin=subprocess.PIPE, stdout=subprocess.PIPE, stderr=subprocess.DEVNULL)
inbox = queue.Queue()

def reader():
    while True:
        headers = {}
        while (line := p.stdout.readline().decode()) not in ("\r\n", ""):
            k, v = line.split(":", 1); headers[k.lower()] = v.strip()
        if not headers:
            return
        inbox.put(json.loads(p.stdout.read(int(headers["content-length"]))))

threading.Thread(target=reader, daemon=True).start()

def send(msg):
    data = json.dumps({"jsonrpc": "2.0", **msg}).encode()
    p.stdin.write(b"Content-Length: %d\r\n\r\n" % len(data) + data); p.stdin.flush()

def wait(pred, timeout=10):
    out = []
    try:
        while True:
            m = inbox.get(timeout=timeout); out.append(m)
            if pred(m):
                return m, out
    except queue.Empty:
        return None, out

uri = path.as_uri(); text = path.read_text()
send({"id": 1, "method": "initialize", "params": {"processId": None, "rootUri": path.parent.as_uri(), "capabilities": {}}})
init, _ = wait(lambda m: m.get("id") == 1)
caps = init["result"]["capabilities"]
print("server:", init["result"].get("serverInfo"), "\ncapabilities:", sorted(caps))
send({"method": "initialized", "params": {}})
send({"method": "textDocument/didOpen", "params": {"textDocument": {"uri": uri, "languageId": "scad", "version": 1, "text": text}}})
diag, _ = wait(lambda m: m.get("method") == "textDocument/publishDiagnostics", 5)
print("diagnostics:", [d["message"] for d in diag["params"]["diagnostics"]] if diag else "none published")
send({"id": 2, "method": "textDocument/completion", "params": {"textDocument": {"uri": uri}, "position": {"line": 2, "character": 2}}})
comp, _ = wait(lambda m: m.get("id") == 2)
items = comp.get("result") or []
items = items.get("items", []) if isinstance(items, dict) else items
print("completion items:", len(items), [i["label"] for i in items[:8]])
send({"id": 3, "method": "textDocument/formatting", "params": {"textDocument": {"uri": uri}, "options": {"tabSize": 2, "insertSpaces": True}}})
fmt, _ = wait(lambda m: m.get("id") == 3)
print("formatting:", "error " + str(fmt.get("error")) if fmt.get("error") else f"{len(fmt.get('result') or [])} edits")
p.kill()
