import React from 'react';
import { Logo } from '../brand/Logo.jsx';
import { Button } from '../core/Button.jsx';
export function SiteHeader({items=['Home','About','Products','Innovation','Quality','Contact'],active='Home',onNavigate,assetBase,cartCount=0,lang='EN',onLang,onCta,ctaLabel='Shop'}){
  return <header style={{height:'var(--header-h)',display:'flex',alignItems:'center',gap:32,padding:'0 32px',background:'var(--surface-white)',borderBottom:'1px solid var(--border-subtle)',position:'sticky',top:0,zIndex:10}}>
    <a onClick={()=>onNavigate&&onNavigate('Home')} style={{cursor:'pointer',display:'flex',alignItems:'center',gap:10}}>
      <Logo variant="symbol" height={44} assetBase={assetBase}/>
      <Logo variant="wordmark" height={18} assetBase={assetBase}/>
    </a>
    <nav style={{display:'flex',gap:4,flex:1,justifyContent:'center'}}>
      {items.map(it=>{const a=it===active;return <a key={it} onClick={()=>onNavigate&&onNavigate(it)} style={{cursor:'pointer',padding:'8px 14px',borderRadius:'var(--radius-pill)',fontSize:14,fontWeight:a?700:500,textDecoration:'none',
        color:'var(--text-primary)',background:a?'var(--accent-soft)':'transparent'}}>{it}</a>})}
    </nav>
    <div style={{display:'flex',alignItems:'center',gap:12}}>
      <button onClick={onLang} style={{background:'none',border:'1px solid var(--border-strong)',borderRadius:'var(--radius-pill)',padding:'6px 12px',fontSize:13,fontWeight:600,cursor:'pointer',color:'var(--text-primary)',fontFamily:lang==='EN'?'var(--font-arabic)':'var(--font-body)'}}>{lang==='EN'?'عربي':'EN'}</button>
      <Button size="sm" onClick={onCta}>{ctaLabel}{cartCount>0&&<span style={{marginLeft:4,minWidth:18,height:18,padding:'0 5px',borderRadius:9,background:'var(--brand-amber)',color:'var(--brand-charcoal)',fontSize:11,display:'inline-grid',placeItems:'center'}}>{cartCount}</span>}</Button>
    </div>
  </header>;
}