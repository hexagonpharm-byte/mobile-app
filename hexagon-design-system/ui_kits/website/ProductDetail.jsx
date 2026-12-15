function ProductDetail({id,go,addToCart}){
  const {ProductGallery,Badge,Button,BenefitList,IngredientPanel,FAQ,DownloadPanel,SectionHeader}=window.HexagonPharmDesignSystem_136ef4;
  const p=PRODUCTS.find(x=>x.id===id)||PRODUCTS[0];
  return <div style={{display:'grid',gap:64,padding:'32px 48px 88px',maxWidth:1200,margin:'0 auto'}}>
    <div style={{fontSize:13,color:'var(--text-secondary)'}}><a onClick={()=>go('Products')} style={{cursor:'pointer'}}>Products</a> / {p.family} / <span style={{color:'var(--text-primary)'}}>{p.name}</span></div>
    <section style={{display:'grid',gridTemplateColumns:'1fr 1fr',gap:56,alignItems:'start'}}>
      <ProductGallery images={p.gallery||(p.image?[p.image]:[])} alt={p.name}/>
      <div style={{display:'grid',gap:18,justifyItems:'start'}}>
        <div style={{display:'flex',gap:8}}><Badge tone={{'NanoBee':'nanobee','NanoChest':'nanochest','Nano Gutis':'gutis','Black Jaguar':'jaguar'}[p.family]||'bacillus'}>{p.family}</Badge>{p.status&&<Badge tone={p.status}/>}</div>
        <h1 style={{fontSize:40,fontWeight:800,letterSpacing:'-.02em'}}>{p.name}</h1>
        <div style={{fontSize:14,color:'var(--text-secondary)'}}>{[p.form,p.packSize].filter(Boolean).join(' · ')}</div>
        <p style={{fontSize:17}}>{p.desc}</p>
        {p.benefits.length>0&&<BenefitList items={p.benefits}/>}
        {p.usage&&<p style={{fontSize:14,color:'var(--text-body)'}}><b>Direction of use:</b> {p.usage}</p>}
        <div style={{display:'flex',gap:12,alignItems:'center',marginTop:8}}>
          {p.price&&<span style={{font:'800 24px var(--font-heading)',color:'var(--text-primary)',marginRight:8}}>{p.price}</span>}
          <Button variant="accent" size="lg" disabled={p.status==='coming-soon'} onClick={addToCart}>{p.status==='coming-soon'?'Coming soon':'Add to cart'}</Button>
          <Button variant="secondary" size="lg">Find a pharmacy</Button>
        </div>
        <p style={{fontSize:13,color:'var(--text-secondary)',borderTop:'1px solid var(--border-subtle)',paddingTop:14}}>{p.family==='NanoBee'?'Consult a healthcare provider before use. Not suitable for people allergic to bee products.':'Dietary supplement. Consult a healthcare provider before use. Keep out of reach of children.'}</p>
      </div>
    </section>
    <section style={{display:'grid',gridTemplateColumns:'1.3fr 1fr',gap:32,alignItems:'start'}}>
      <div style={{display:'grid',gap:20}}><SectionHeader title="Composition"/>
        {p.ingredients.length?<IngredientPanel ingredients={p.ingredients} note="Amounts shown only where confirmed on the approved label."/>:<div style={{padding:24,border:'1px dashed var(--border-strong)',borderRadius:'var(--radius-card)',fontSize:14,color:'var(--text-secondary)'}}>Composition pending approved label data.</div>}
      </div>
      <DownloadPanel description="For pharmacists and healthcare professionals." files={[{name:'Patient information leaflet',size:'Placeholder'},{name:'Product specification sheet',size:'Placeholder'}]}/>
    </section>
    <section style={{display:'grid',gap:20,maxWidth:760}}><SectionHeader title="FAQs"/><FAQ items={FAQS.slice(0,2)}/></section>
  </div>;
}
window.ProductDetail=ProductDetail;