function About({go}){
  const {SectionHeader,HexFrame,CTABanner,Logo}=window.HexagonPharmDesignSystem_136ef4;
  const values=[['Quality','Delivering what we promise and exceeding expectations.'],['Innovation','Nanotechnology applied to bee-derived ingredients.'],['Education','Clear, honest information about every product.'],['Sustainability','Natural sources, responsibly used.']];
  return <div style={{display:'grid',gap:80,padding:'56px 48px 88px',maxWidth:1200,margin:'0 auto'}}>
    <section style={{display:'grid',gridTemplateColumns:'1.2fr 1fr',gap:56,alignItems:'center'}}>
      <div style={{display:'grid',gap:20}}><SectionHeader eyebrow="About us" title="Combining nature and advanced technology"/>
        <p style={{fontSize:17}}>We are an entrepreneurial nutraceutical company focusing on innovation, simplicity and efficiency at all levels of the value chain in order to deliver cost-efficient products.</p>
        <p style={{fontSize:17}}>We are committed to providing natural, bee-derived solutions to promote health and vitality. From research to relief, we bring you the healing power of nature.</p></div>
      <div style={{display:'grid',placeItems:'center'}}><HexFrame size={360} tone="soft"><Logo height={240} assetBase="../../assets/logo/"/></HexFrame></div>
    </section>
    <section style={{display:'grid',gap:28}}><SectionHeader eyebrow="Our values" title="What guides us"/>
      <div style={{display:'grid',gridTemplateColumns:'repeat(4,minmax(0,1fr))',gap:20}}>{values.map(([t,d])=><div key={t} style={{background:'var(--surface-card)',border:'1px solid var(--border-subtle)',borderRadius:'var(--radius-card)',padding:24,display:'grid',gap:12,alignContent:'start'}}>
        <span style={{width:32,height:28,clipPath:'var(--hex-clip)',background:'var(--brand-amber)'}}/><h4 style={{fontSize:19}}>{t}</h4><p style={{fontSize:14,color:'var(--text-secondary)'}}>{d}</p></div>)}</div>
    </section>
    <CTABanner tone="light" title="Association Land, Unit 13, Plot 21, Ismailia, Egypt" description="+201064103537 · Info@hexagonpharm.com" ctaLabel="Contact us" onCta={()=>go('Contact')}/>
  </div>;
}
window.About=About;