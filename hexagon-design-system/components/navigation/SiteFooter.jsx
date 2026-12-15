import React from 'react';
import { Logo } from '../brand/Logo.jsx';
export function SiteFooter({assetBase,columns}){
  const cols=columns||[
    {title:'Our products',links:['NanoBee','Nano Bacillus','NanoChest','NanoVita']},
    {title:'Company',links:['About','Innovation','Quality','Contact']},
    {title:'Contact information',links:['Association Land, Unit 13, Plot 21, Ismailia, Egypt','+201064103537','Info@hexagonpharm.com']}
  ];
  return <footer style={{background:'var(--surface-sunken)',borderTop:'1px solid var(--border-subtle)',padding:'56px 48px 28px',display:'grid',gap:40}}>
    <div style={{display:'grid',gridTemplateColumns:'1.3fr repeat('+cols.length+',minmax(0,1fr))',gap:40}}>
      <div style={{display:'grid',gap:14,alignContent:'start'}}>
        <div style={{background:'var(--surface-white)',borderRadius:'var(--radius-card)',padding:16,width:'fit-content'}}><Logo height={84} assetBase={assetBase}/></div>
        <p style={{fontSize:14,lineHeight:1.6,color:'var(--text-body)',margin:0,maxWidth:300}}>We are committed to providing natural, bee-derived solutions to promote health and vitality.</p>
      </div>
      {cols.map(c=><div key={c.title} style={{display:'grid',gap:10,alignContent:'start'}}>
        <h4 style={{fontFamily:'var(--font-heading)',fontSize:14,fontWeight:700,margin:'0 0 4px',color:'var(--text-heading)'}}>{c.title}</h4>
        {c.links.map(l=><a key={l} href="#" style={{fontSize:14,color:'var(--text-body)',textDecoration:'none'}}>{l}</a>)}
      </div>)}
    </div>
    <div style={{display:'flex',justifyContent:'space-between',paddingTop:20,borderTop:'1px solid var(--border-subtle)',fontSize:13,color:'var(--text-secondary)'}}>
      <span>© 2026 Hexagon Pharm. All rights reserved.</span><span>Facebook · Instagram</span>
    </div>
  </footer>;
}