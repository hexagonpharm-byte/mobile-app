function Products({openProduct}){
  const {SectionHeader,ProductCard}=window.HexagonPharmDesignSystem_136ef4;
  const fams=['All','NanoBee','Nano Bacillus','NanoChest','Nano Gutis','Black Jaguar'];
  const [f,setF]=React.useState('All');
  const list=PRODUCTS.filter(p=>f==='All'||p.family===f);
  return <div style={{display:'grid',gap:32,padding:'48px 48px 88px',maxWidth:1200,margin:'0 auto'}}>
    <SectionHeader eyebrow="Shop" title="Product portfolio" description="Every product carries the Hexagon Pharm endorsement."/>
    <div style={{display:'flex',gap:8,flexWrap:'wrap'}}>{fams.map(x=><button key={x} onClick={()=>setF(x)} style={{padding:'8px 16px',borderRadius:'var(--radius-pill)',border:'1px solid '+(f===x?'var(--brand-charcoal)':'var(--border-strong)'),background:f===x?'var(--brand-charcoal)':'var(--surface-white)',color:f===x?'var(--neutral-25)':'var(--text-primary)',font:'600 14px var(--font-body)',cursor:'pointer',whiteSpace:'nowrap'}}>{x}</button>)}</div>
    <div style={{display:'grid',gridTemplateColumns:'repeat(4,minmax(0,1fr))',gap:20}}>{list.map(p=><ProductCard key={p.id} {...p} onClick={()=>openProduct(p.id)}/>)}</div>
  </div>;
}
window.Products=Products;