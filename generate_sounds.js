const fs = require('fs');
const path = require('path');

function writeWav(filename, frequency, durationMs) {
  const sampleRate = 44100;
  const numChannels = 1;
  const bitsPerSample = 16;
  const byteRate = sampleRate * numChannels * bitsPerSample / 8;
  const blockAlign = numChannels * bitsPerSample / 8;
  const numSamples = Math.floor(sampleRate * durationMs / 1000);
  const dataSize = numSamples * numChannels * bitsPerSample / 8;
  const fileSize = 36 + dataSize;

  const buffer = Buffer.alloc(44 + dataSize);

  // RIFF header
  buffer.write('RIFF', 0);
  buffer.writeUInt32LE(fileSize, 4);
  buffer.write('WAVE', 8);

  // fmt chunk
  buffer.write('fmt ', 12);
  buffer.writeUInt32LE(16, 16); // Subchunk1Size (16 for PCM)
  buffer.writeUInt16LE(1, 20); // AudioFormat (1 for PCM)
  buffer.writeUInt16LE(numChannels, 22);
  buffer.writeUInt32LE(sampleRate, 24);
  buffer.writeUInt32LE(byteRate, 28);
  buffer.writeUInt16LE(blockAlign, 32);
  buffer.writeUInt16LE(bitsPerSample, 34);

  // data chunk
  buffer.write('data', 36);
  buffer.writeUInt32LE(dataSize, 40);

  // Generate sine wave
  for (let i = 0; i < numSamples; i++) {
    const t = i / sampleRate;
    const angle = t * frequency * 2 * Math.PI;
    const sample = Math.sin(angle);
    // Apply simple envelope (fade out)
    const envelope = 1 - (i / numSamples);
    const value = Math.floor(sample * 32767 * envelope);
    buffer.writeInt16LE(value, 44 + i * 2);
  }

  const filePath = path.join(__dirname, 'assets', 'sounds', filename);
  fs.writeFileSync(filePath, buffer);
  console.log(`Generated ${filePath}`);
}

// Create directory if not exists
const soundDir = path.join(__dirname, 'assets', 'sounds');
if (!fs.existsSync(soundDir)) {
  fs.mkdirSync(soundDir, { recursive: true });
}

// Generate sounds
writeWav('tick.wav', 1000, 50);      // High pitch short tick
writeWav('woodblock.wav', 800, 100); // Lower pitch, slightly longer
writeWav('beep.wav', 2000, 100);     // Very high pitch beep
