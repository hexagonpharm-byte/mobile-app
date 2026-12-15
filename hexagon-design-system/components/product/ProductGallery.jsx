import React from 'react';
export function ProductGallery({images=[],alt=''}){
  const [i,setI]=React.useState(0);
  return <div style={{display:'grid',gap:12}}>
    <div style={{aspectRatio:'1/1',background:'var(--surface-warm)',border:'1px solid var(--border-subtle)',borderRadius:'var(--radius-card)',display:'grid',placeItems:'center',overflow:'hidden'}}>
      {images[i]?<img src={images[i]} alt={alt} style={{width:'82%',height:'82%',objectFit:'contain'}}/>:<span style={{fontSize:13,color:'var(--text-secondary)'}}>Approved product photo</span>}
    </div>
    {images.length>1&&<div style={{display:'flex',gap:10}}>{images.map((src,k)=><button key={k} onClick={()=>setI(k)}
      style={{width:68,height:68,padding:0,borderRadius:'var(--radius-control)',background:'var(--surface-warm)',cursor:'pointer',overflow:'hidden',
      border:k===i?'2px solid var(--brand-amber)':'1px solid var(--border-subtle)'}}><img src={src} alt="" style={{width:'80%',height:'80%',objectFit:'contain'}}/></button>)}</div>}
  </div>;
}