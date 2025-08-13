// toggle-voice.cjs
const { Client } = require("node-osc");

// 引数で宛先を変えたい場合: node toggle-voice.cjs 127.0.0.1 9000
const host = process.argv[2] || "127.0.0.1";
const port = Number(process.argv[3] || 9000);
const addr = "/input/Voice"; // VRChatのミュート用入力

const client = new Client(host, port);

// 0→1→0 の短いパルスでトグル（Microphone Behaviour=Toggle想定）
function pulseToggle() {
  // 1(押下)
  client.send(addr, 1.0, (err) => {
    if (err) console.error("send press error:", err);
    setTimeout(() => {
      // 0(離す)
      client.send(addr, 0.0, (err2) => {
        if (err2) console.error("send release error:", err2);
        // 少し待ってから終了（送信バッファの都合）
        setTimeout(() => client.close(), 10);
      });
    }, 50); // 50ms程度で十分
  });
}

pulseToggle();
