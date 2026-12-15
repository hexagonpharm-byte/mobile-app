import React from 'react';
export function DownloadPanel({title='Professional resources',description,files=[]}){
  return <div style={{background:'var(--surface-sunken)',borderRadius:'var(--radius-card)',padding:24,display:'grid',gap:16}}>
    <div style={{display:'grid',gap:4}}>
      <h4 style={{fontFamily:'var(--font-heading)',fontWeight:700,fontSize:18,margin:0,color:'var(--text-heading)'}}>{title}</h4>
      {description&&<p style={{fontSize:14,margin:0,color:'var(--text-secondary)'}}>{description}</p>}
    </div>
    <div style={{display:'grid',gap:8}}>{files.map((f,i)=><a key={i} href={f.href||'#'} style={{display:'grid',gridTemplateColumns:'auto 1fr auto',gap:14,alignItems:'center',padding:'12px 14px',background:'var(--surface-white)',border:'1px solid var(--border-subtle)',borderRadius:'var(--radius-control)',textDecoration:'none',color:'inherit'}}>
      <span style={{fontFamily:'var(--font-mono)',fontSize:11,fontWeight:500,padding:'4px 6px',borderRadius:'var(--radius-xs)',background:'var(--brand-charcoal)',color:'var(--neutral-25)'}}>{f.type||'PDF'}</span>
      <span style={{display:'grid'}}><span style={{fontWeight:600,fontSize:14,color:'var(--text-primary)'}}>{f.name}</span>{f.size&&<span style={{fontSize:12,color:'var(--text-secondary)'}}>{f.size}</span>}</span>
      <span style={{fontSize:13,fontWeight:600,color:'var(--text-accent)'}}>Download ↓</span>
    </a>)}</div>
  </div>;
}