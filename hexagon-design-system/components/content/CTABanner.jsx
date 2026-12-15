import React from 'react';
import { Button } from '../core/Button.jsx';
export function CTABanner({title,description,ctaLabel,onCta,children,tone='dark'}){
  const dark=tone==='dark';
  return <section style={{display:'grid',gridTemplateColumns:'minmax(0,1fr) auto',gap:32,alignItems:'center',padding:'40px 44px',borderRadius:'var(--radius-lg)',position:'relative',overflow:'hidden',
    background:dark?'var(--surface-inverse)':'var(--surface-highlight)'}}>
    <div style={{position:'absolute',right:-40,top:-30,width:220,height:190,clipPath:'var(--hex-clip)',background:dark?'var(--surface-inverse-2)':'var(--amber-200)',opacity:.6}}/>
    <div style={{display:'grid',gap:8,position:'relative'}}>
      <h3 style={{fontFamily:'var(--font-heading)',fontWeight:800,fontSize:28,lineHeight:1.2,margin:0,color:dark?'var(--neutral-25)':'var(--text-heading)'}}>{title}</h3>
      {description&&<p style={{fontSize:15,margin:0,color:dark?'var(--neutral-200)':'var(--text-body)'}}>{description}</p>}
    </div>
    <div style={{position:'relative'}}>{children||(ctaLabel&&<Button variant="accent" size="lg" onClick={onCta}>{ctaLabel}</Button>)}</div>
  </section>;
}