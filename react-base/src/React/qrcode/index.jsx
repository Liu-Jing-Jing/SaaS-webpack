import React, { useEffect, useRef } from 'react';

const getBackingStorePixelRatio = (ctx) => {
  return (
    ctx.webkitBackingStorePixelRatio ||
    ctx.mozBackingStorePixelRatio ||
    ctx.msBackingStorePixelRatio ||
    ctx.oBackingStorePixelRatio ||
    ctx.backingStorePixelRatio ||
    1
  );
};

const QRCode = ({ value = 'L', size = 80, level = 'L', bgColor = '#FFFFFF', fgColor = '#000000' }) => {
  const canvasRef = useRef(null);

  const render = () => {
    if (!canvasRef.current) return;

    const QRCodeImpl = require('qr.js/lib/QRCode');
    const ErrorCorrectLevel = require('qr.js/lib/ErrorCorrectLevel');

    const qrcode = new QRCodeImpl(-1, ErrorCorrectLevel[level]);
    qrcode.addData(value);
    qrcode.make();

    const canvas = canvasRef.current;
    const ctx = canvas.getContext('2d');
    const cells = qrcode.modules;
    const tileW = size / cells.length;
    const tileH = size / cells.length;
    const scale = (window.devicePixelRatio || 1) / getBackingStorePixelRatio(ctx);
    canvas.height = canvas.width = size * scale;
    ctx.scale(scale, scale);

    cells.forEach((row, rdx) => {
      row.forEach((cell, cdx) => {
        ctx.fillStyle = cell ? fgColor : bgColor;
        const w = (Math.ceil((cdx + 1) * tileW) - Math.floor(cdx * tileW));
        const h = (Math.ceil((rdx + 1) * tileH) - Math.floor(rdx * tileH));
        ctx.fillRect(Math.round(cdx * tileW), Math.round(rdx * tileH), w, h);
      });
    });
  };

  useEffect(() => {
    render();
    console.log(value);
  }, [value, size, level, bgColor, fgColor]);

  return (
    <canvas
      ref={canvasRef}
      style={{ height: `${size}px`, width: `${size}px` }}
      height={size}
      width={size}
    />
  );
};

export default QRCode;