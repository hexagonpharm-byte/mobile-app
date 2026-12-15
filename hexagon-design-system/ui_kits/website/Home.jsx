function Home({go,openProduct}){
  const {ProductHero,SectionHeader,ProductCard,ProductFamilyCard,FAQ,CTABanner,Button,Input,BenefitList}=window.HexagonPharmDesignSystem_136ef4;
  const featured=PRODUCTS.slice(0,4);
  const nano=[['Medicine that targets the problem','Delivers active ingredients where the body needs them.'],['Better absorption = better results','Nano formulations dissolve better, so your body gets the full benefit.'],['Supercharging skin care','Helps vitamins and moisturizers penetrate deeper into the skin.'],['Faster wound healing','Tiny scaffolds help the body rebuild damaged tissue.']];
  return <div style={{display:'grid',gap:88,padding:'40px 48px 88px',maxWidth:1200,margin:'0 auto'}}>
    <ProductHero tone="dark" eyebrow="Hexagon Pharm" title="Dedicated for innovations for life" description="Delivering what we promise and exceeding expectations. Our support team is available 24/7 to resolve any product issues." image={IMG} primaryCta="Shop now" secondaryCta="About us" onPrimary={()=>go('Products')} onSecondary={()=>go('About')}/>
    <section style={{display:'grid',gridTemplateColumns:'1fr 1fr',gap:48,alignItems:'center'}}>
      <SectionHeader eyebrow="Who we are" title="Nature and advanced technology, working together"/>
      <div style={{display:'grid',gap:16,justifyItems:'start'}}><p style={{fontSize:17}}>We are an entrepreneurial nutraceutical company focusing on innovation, simplicity and efficiency at all levels of the value chain in order to deliver cost-efficient products.</p><Button variant="secondary" onClick={()=>go('About')}>Know more →</Button></div>
    </section>
    <section style={{display:'grid',gap:28}}>
      <SectionHeader eyebrow="Our products" title="Featured products" action={<Button variant="secondary" onClick={()=>go('Products')}>All products</Button>}/>
      <div style={{display:'grid',gridTemplateColumns:'repeat(4,minmax(0,1fr))',gap:20}}>{featured.map(p=><ProductCard key={p.id} {...p} onClick={()=>openProduct(p.id)}/>)}</div>
    </section>
    <section style={{background:'var(--surface-white)',border:'1px solid var(--border-subtle)',borderRadius:'var(--radius-lg)',padding:48,display:'grid',gridTemplateColumns:'1fr 1.2fr',gap:48}}>
      <SectionHeader eyebrow="Innovation" title="Nanotechnology: transforming modern medicine" description="By using materials 100,000 times smaller than a strand of hair, scientists can design medicines that are smarter, faster and more effective."/>
      <div style={{display:'grid',gridTemplateColumns:'1fr 1fr',gap:24}}>{nano.map(([t,d],i)=><div key={t} style={{display:'grid',gap:8,alignContent:'start'}}>
        <span style={{width:40,height:35,clipPath:'var(--hex-clip)',background:i===1?'var(--brand-amber)':'var(--amber-100)',display:'grid',placeItems:'center',font:'700 14px var(--font-heading)',color:'var(--brand-charcoal)'}}>{i+1}</span>
        <h4 style={{fontSize:17}}>{t}</h4><p style={{fontSize:14,color:'var(--text-secondary)'}}>{d}</p></div>)}</div>
    </section>
    <section style={{display:'grid',gap:28}}>
      <SectionHeader eyebrow="Product families" title="One parent brand, six families"/>
      <div style={{display:'grid',gridTemplateColumns:'repeat(2,minmax(0,1fr))',gap:20}}>
        <ProductFamilyCard family="nanobee" name="NanoBee" description="Bee venom and royal jelly, in tablets, ointment and spray." count={4} image={IMG} onClick={()=>go('Products')}/>
        <ProductFamilyCard family="bacillus" name="Nano Bacillus" description="Drops and chewable tablets." count={2} onClick={()=>go('Products')}/>
        <ProductFamilyCard family="nanochest" name="NanoChest" description="Syrup." count={1} onClick={()=>go('Products')}/>
        <ProductFamilyCard family="nanovita" name="NanoVita" description="Vitamin water in five flavors." onClick={()=>go('Products')}/>
        <ProductFamilyCard family="gutis" name="Nano Gutis" description="Chewable tablets for gut comfort. Orange flavor." count={1} image="../../assets/products/nano-gutis-box.jpeg" onClick={()=>openProduct('nano-gutis')}/>
        <ProductFamilyCard family="jaguar" name="Black Jaguar" description="Natural energy supplement for men." count={1} image="../../assets/products/black-jaguar-box.png" onClick={()=>openProduct('black-jaguar')}/>
      </div>
    </section>
    <section style={{display:'grid',gridTemplateColumns:'1fr 1.4fr',gap:48}}>
      <SectionHeader eyebrow="FAQ" title="Questions about bee-derived products" description="Doctors recommend our bee venom products, utilizing advanced nanotechnology for better absorption of active ingredients."/>
      <FAQ items={FAQS}/>
    </section>
    <CTABanner title="Get notified with the offers and latest innovations" description="It’s free and not spammy."><div style={{display:'flex',gap:8,alignItems:'flex-end'}}><Input placeholder="Email address" style={{width:240}}/><Button variant="accent">Subscribe</Button></div></CTABanner>
  </div>;
}
window.Home=Home;