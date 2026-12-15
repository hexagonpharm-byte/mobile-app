import React from 'react';
const FILES={full:'hexagonpharm-logo.png',symbol:'hexagonpharm-symbol.png',wordmark:'hexagonpharm-wordmark.png'};
export function Logo({variant='full',height=48,assetBase='assets/logo/',alt='Hexagon Pharm',style}){
  return <img src={assetBase+FILES[variant]} alt={alt} style={{height,width:'auto',display:'block',...style}}/>;
}