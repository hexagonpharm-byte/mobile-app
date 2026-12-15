import React from 'react';
export function HexFrame({size=160,tone='outline',orientation='flat',children,style}){
  const clip=orientation==='pointy'?'var(--hex-clip-pointy)':'var(--hex-clip)';
  const w=orientation==='pointy'?size*0.87:size, h=orientation==='pointy'?size:size*0.87;
  const fill={amber:'var(--brand-amber)',charcoal:'var(--brand-charcoal)',soft:'var(--amber-100)',white:'var(--surface-white)',outline:'var(--brand-charcoal)'}[tone];
  const inner=tone==='outline';
  return <div style={{width:w,height:h,clipPath:clip,background:fill,display:'grid',placeItems:'center',flexShrink:0,...style}}>
    {inner?<div style={{width:w-8,height:h-8,clipPath:clip,background:'var(--surface-white)',display:'grid',placeItems:'center',overflow:'hidden'}}>{children}</div>:children}
  </div>;
}