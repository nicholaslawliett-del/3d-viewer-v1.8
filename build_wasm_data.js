const fs = require('fs');
const path = require('path');

const wasmPath = path.join(__dirname, 'libs', 'occt-import-js.wasm');
const outPath = path.join(__dirname, 'libs', 'occt-wasm-data.js');

if (fs.existsSync(wasmPath)) {
    console.log('Reading WASM file...');
    const buf = fs.readFileSync(wasmPath);
    console.log('Encoding base64 (' + (buf.length / 1024 / 1024).toFixed(2) + ' MB)...');
    const b64 = buf.toString('base64');
    console.log('Writing ' + outPath + '...');
    fs.writeFileSync(outPath, 'window.OCCT_WASM_BASE64 = "' + b64 + '";\n', 'utf8');
    console.log('SUCCESS! File generated. Size: ' + (fs.statSync(outPath).size / 1024 / 1024).toFixed(2) + ' MB');
} else {
    console.error('WASM file not found at: ' + wasmPath);
}
