import type { Schema, Struct } from '@strapi/strapi';

export interface SectionsCompanyLogos extends Struct.ComponentSchema {
  collectionName: 'components_sections_company_logos';
  info: {
    description: 'Company logos section for social proof';
    displayName: 'Company Logos';
  };
  attributes: {
    logos: Schema.Attribute.Component<'shared.company-logo', true>;
  };
}

export interface SectionsDomainSearch extends Struct.ComponentSchema {
  collectionName: 'components_sections_domain_search';
  info: {
    description: 'Domain search section with TLD options and features';
    displayName: 'Domain Search';
  };
  attributes: {
    description: Schema.Attribute.Text &
      Schema.Attribute.Required &
      Schema.Attribute.DefaultTo<'Search for available domains including .af domains for Afghanistan'>;
    features: Schema.Attribute.Component<'shared.feature-item', true>;
    heading: Schema.Attribute.String &
      Schema.Attribute.Required &
      Schema.Attribute.DefaultTo<'Find Your Perfect Domain'>;
    placeholder: Schema.Attribute.String &
      Schema.Attribute.Required &
      Schema.Attribute.DefaultTo<'Enter your domain name'>;
    tlds: Schema.Attribute.Component<'shared.tld-option', true>;
  };
}

export interface SectionsEnhancedCta extends Struct.ComponentSchema {
  collectionName: 'components_sections_enhanced_ctas';
  info: {
    description: 'Enhanced call-to-action section with trust indicators';
    displayName: 'Enhanced CTA';
  };
  attributes: {
    description: Schema.Attribute.Text &
      Schema.Attribute.Required &
      Schema.Attribute.DefaultTo<'Join thousands of satisfied customers who trust Momtaz Host for their hosting needs. Get started today and experience the difference.'>;
    finalCta: Schema.Attribute.Component<'shared.final-cta', false>;
    heading: Schema.Attribute.String &
      Schema.Attribute.Required &
      Schema.Attribute.DefaultTo<'Ready to Get Started?'>;
    primaryCta: Schema.Attribute.Component<'shared.button', false>;
    secondaryCta: Schema.Attribute.Component<'shared.button', false>;
    trustIndicators: Schema.Attribute.Component<'shared.trust-indicator', true>;
  };
}

export interface SectionsGoogleWorkspace extends Struct.ComponentSchema {
  collectionName: 'components_sections_google_workspace';
  info: {
    description: 'Google Workspace section with features and CTAs';
    displayName: 'Google Workspace';
  };
  attributes: {
    description: Schema.Attribute.Text &
      Schema.Attribute.Required &
      Schema.Attribute.DefaultTo<'As an official Google Workspace Partner, we help you set up and manage professional business email, cloud storage, and team collaboration tools like Gmail, Drive, Docs, Meet, and more \u2014 all under your custom domain.'>;
    features: Schema.Attribute.Component<'shared.feature-item', true>;
    heading: Schema.Attribute.String &
      Schema.Attribute.Required &
      Schema.Attribute.DefaultTo<'Professional Email &\nCollaboration - Powered by\nGoogle'>;
    image: Schema.Attribute.Media<'images'> & Schema.Attribute.Required;
    primaryCta: Schema.Attribute.Component<'shared.button', false>;
    secondaryCta: Schema.Attribute.Component<'shared.button', false>;
  };
}

export interface SectionsHeroSection extends Struct.ComponentSchema {
  collectionName: 'components_sections_hero_sections';
  info: {
    description: 'Main hero section with badge, heading, description, CTAs and social proof';
    displayName: 'Hero Section';
  };
  attributes: {
    badge: Schema.Attribute.String &
      Schema.Attribute.Required &
      Schema.Attribute.DefaultTo<'Professional Hosting Solutions'>;
    description: Schema.Attribute.Text &
      Schema.Attribute.Required &
      Schema.Attribute.DefaultTo<'Keep your website running smoothly with reliable hosting solutions. Manage domains, hosting, and applications quickly, easily & efficiently.'>;
    heading: Schema.Attribute.Text &
      Schema.Attribute.Required &
      Schema.Attribute.DefaultTo<'All in one Web hosting\nfor your business'>;
    heroImage: Schema.Attribute.Media<'images'> & Schema.Attribute.Required;
    primaryCta: Schema.Attribute.Component<'shared.button', false>;
    secondaryCta: Schema.Attribute.Component<'shared.button', false>;
    socialProof: Schema.Attribute.Component<'shared.social-proof', false>;
  };
}

export interface SectionsPricingSection extends Struct.ComponentSchema {
  collectionName: 'components_sections_pricing_sections';
  info: {
    description: 'Hosting plans pricing section';
    displayName: 'Pricing Section';
  };
  attributes: {
    ctaButton: Schema.Attribute.Component<'shared.button', false>;
    ctaText: Schema.Attribute.String &
      Schema.Attribute.Required &
      Schema.Attribute.DefaultTo<'Need help choosing the right plan?'>;
    description: Schema.Attribute.Text &
      Schema.Attribute.Required &
      Schema.Attribute.DefaultTo<'From shared hosting to powerful VPS solutions, we have the perfect plan for your needs.'>;
    heading: Schema.Attribute.String &
      Schema.Attribute.Required &
      Schema.Attribute.DefaultTo<'Choose Your Perfect Hosting Plan'>;
    plans: Schema.Attribute.Component<'shared.pricing-plan', true>;
  };
}

export interface SectionsServicesSection extends Struct.ComponentSchema {
  collectionName: 'components_sections_services_sections';
  info: {
    description: 'Services overview section with cards';
    displayName: 'Services Section';
  };
  attributes: {
    description: Schema.Attribute.Text &
      Schema.Attribute.Required &
      Schema.Attribute.DefaultTo<'Explore our complete range of services tailored\nfor individuals, startups, and enterprises.'>;
    heading: Schema.Attribute.String &
      Schema.Attribute.Required &
      Schema.Attribute.DefaultTo<'One Partner. All Your Digital Needs.'>;
    services: Schema.Attribute.Component<'shared.service-card', true>;
  };
}

export interface SectionsTestimonials extends Struct.ComponentSchema {
  collectionName: 'components_sections_testimonials';
  info: {
    description: 'Customer testimonials section';
    displayName: 'Testimonials';
  };
  attributes: {
    description: Schema.Attribute.Text &
      Schema.Attribute.Required &
      Schema.Attribute.DefaultTo<"Don't just take our word for it. Here's what our satisfied customers have to say about their experience with Momtaz Host.">;
    heading: Schema.Attribute.String &
      Schema.Attribute.Required &
      Schema.Attribute.DefaultTo<'What Our Customers Say'>;
    overallRating: Schema.Attribute.Component<'shared.overall-rating', false>;
    testimonials: Schema.Attribute.Component<'shared.testimonial', true>;
  };
}

export interface SectionsWhyChooseUs extends Struct.ComponentSchema {
  collectionName: 'components_sections_why_choose_us';
  info: {
    description: 'Why choose us section with features and stats';
    displayName: 'Why Choose Us';
  };
  attributes: {
    description: Schema.Attribute.Text &
      Schema.Attribute.Required &
      Schema.Attribute.DefaultTo<"We're committed to providing the best hosting experience with unmatched reliability, security, and support.">;
    features: Schema.Attribute.Component<'shared.feature-card', true>;
    heading: Schema.Attribute.String &
      Schema.Attribute.Required &
      Schema.Attribute.DefaultTo<'Why Choose Momtaz Host?'>;
    stats: Schema.Attribute.Component<'shared.stats-section', false>;
  };
}

export interface SharedAvatar extends Struct.ComponentSchema {
  collectionName: 'components_shared_avatars';
  info: {
    description: 'User avatar component';
    displayName: 'Avatar';
  };
  attributes: {
    backgroundColor: Schema.Attribute.Enumeration<
      ['primary', 'secondary', 'accent']
    > &
      Schema.Attribute.DefaultTo<'primary'>;
    initials: Schema.Attribute.String & Schema.Attribute.Required;
  };
}

export interface SharedButton extends Struct.ComponentSchema {
  collectionName: 'components_shared_buttons';
  info: {
    description: 'Reusable button component';
    displayName: 'Button';
  };
  attributes: {
    href: Schema.Attribute.String;
    icon: Schema.Attribute.String;
    onClick: Schema.Attribute.String;
    size: Schema.Attribute.Enumeration<['sm', 'default', 'lg']> &
      Schema.Attribute.DefaultTo<'default'>;
    text: Schema.Attribute.String & Schema.Attribute.Required;
    variant: Schema.Attribute.Enumeration<
      ['default', 'secondary', 'outline', 'ghost']
    > &
      Schema.Attribute.DefaultTo<'default'>;
  };
}

export interface SharedCompanyLogo extends Struct.ComponentSchema {
  collectionName: 'components_shared_company_logos';
  info: {
    description: 'Company logo item';
    displayName: 'Company Logo';
  };
  attributes: {
    logo: Schema.Attribute.Media<'images'>;
    name: Schema.Attribute.String & Schema.Attribute.Required;
  };
}

export interface SharedFeatureCard extends Struct.ComponentSchema {
  collectionName: 'components_shared_feature_cards';
  info: {
    description: 'Feature card with icon, title and description';
    displayName: 'Feature Card';
  };
  attributes: {
    description: Schema.Attribute.Text & Schema.Attribute.Required;
    icon: Schema.Attribute.String & Schema.Attribute.Required;
    iconColor: Schema.Attribute.String &
      Schema.Attribute.DefaultTo<'green-600'>;
    title: Schema.Attribute.String & Schema.Attribute.Required;
  };
}

export interface SharedFeatureItem extends Struct.ComponentSchema {
  collectionName: 'components_shared_feature_items';
  info: {
    description: 'Feature item with icon and text';
    displayName: 'Feature Item';
  };
  attributes: {
    icon: Schema.Attribute.String;
    text: Schema.Attribute.String & Schema.Attribute.Required;
  };
}

export interface SharedFinalCta extends Struct.ComponentSchema {
  collectionName: 'components_shared_final_ctas';
  info: {
    description: 'Final call-to-action section';
    displayName: 'Final CTA';
  };
  attributes: {
    description: Schema.Attribute.Text &
      Schema.Attribute.Required &
      Schema.Attribute.DefaultTo<'Our team of experts is here to help you choose the perfect hosting solution for your needs.'>;
    heading: Schema.Attribute.String &
      Schema.Attribute.Required &
      Schema.Attribute.DefaultTo<'Still Have Questions?'>;
    primaryCta: Schema.Attribute.Component<'shared.button', false>;
    secondaryCta: Schema.Attribute.Component<'shared.button', false>;
  };
}

export interface SharedOverallRating extends Struct.ComponentSchema {
  collectionName: 'components_shared_overall_ratings';
  info: {
    description: 'Overall rating display';
    displayName: 'Overall Rating';
  };
  attributes: {
    ctaText: Schema.Attribute.String &
      Schema.Attribute.Required &
      Schema.Attribute.DefaultTo<'Read More Reviews'>;
    description: Schema.Attribute.String &
      Schema.Attribute.Required &
      Schema.Attribute.DefaultTo<'from satisfied customers'>;
    maxRating: Schema.Attribute.Integer &
      Schema.Attribute.Required &
      Schema.Attribute.DefaultTo<5>;
    rating: Schema.Attribute.Decimal &
      Schema.Attribute.Required &
      Schema.Attribute.DefaultTo<4.9>;
    reviewCount: Schema.Attribute.String &
      Schema.Attribute.Required &
      Schema.Attribute.DefaultTo<'1,247 reviews'>;
  };
}

export interface SharedPricingPlan extends Struct.ComponentSchema {
  collectionName: 'components_shared_pricing_plans';
  info: {
    description: 'Hosting plan pricing card';
    displayName: 'Pricing Plan';
  };
  attributes: {
    badgeText: Schema.Attribute.String &
      Schema.Attribute.DefaultTo<'Most Popular'>;
    ctaButton: Schema.Attribute.Component<'shared.button', false>;
    description: Schema.Attribute.String & Schema.Attribute.Required;
    features: Schema.Attribute.Component<'shared.feature-item', true>;
    isPopular: Schema.Attribute.Boolean & Schema.Attribute.DefaultTo<false>;
    name: Schema.Attribute.String & Schema.Attribute.Required;
    period: Schema.Attribute.String &
      Schema.Attribute.Required &
      Schema.Attribute.DefaultTo<'/month'>;
    price: Schema.Attribute.String & Schema.Attribute.Required;
  };
}

export interface SharedSeo extends Struct.ComponentSchema {
  collectionName: 'components_shared_seos';
  info: {
    description: 'SEO metadata component';
    displayName: 'SEO';
  };
  attributes: {
    keywords: Schema.Attribute.Text;
    metaDescription: Schema.Attribute.Text & Schema.Attribute.Required;
    metaTitle: Schema.Attribute.String & Schema.Attribute.Required;
    ogDescription: Schema.Attribute.Text;
    ogImage: Schema.Attribute.Media<'images'>;
    ogTitle: Schema.Attribute.String;
  };
}

export interface SharedServiceCard extends Struct.ComponentSchema {
  collectionName: 'components_shared_service_cards';
  info: {
    description: 'Service card component';
    displayName: 'Service Card';
  };
  attributes: {
    animationDelay: Schema.Attribute.String &
      Schema.Attribute.DefaultTo<'0.1s'>;
    description: Schema.Attribute.Text & Schema.Attribute.Required;
    icon: Schema.Attribute.String & Schema.Attribute.Required;
    title: Schema.Attribute.String & Schema.Attribute.Required;
  };
}

export interface SharedSocialProof extends Struct.ComponentSchema {
  collectionName: 'components_shared_social_proofs';
  info: {
    description: 'Social proof with avatars and stats';
    displayName: 'Social Proof';
  };
  attributes: {
    avatars: Schema.Attribute.Component<'shared.avatar', true>;
    statLabel: Schema.Attribute.String &
      Schema.Attribute.Required &
      Schema.Attribute.DefaultTo<'Trusted by businesses worldwide'>;
    statNumber: Schema.Attribute.String &
      Schema.Attribute.Required &
      Schema.Attribute.DefaultTo<'12k+'>;
  };
}

export interface SharedStatItem extends Struct.ComponentSchema {
  collectionName: 'components_shared_stat_items';
  info: {
    description: 'Individual statistic item';
    displayName: 'Stat Item';
  };
  attributes: {
    label: Schema.Attribute.String & Schema.Attribute.Required;
    number: Schema.Attribute.String & Schema.Attribute.Required;
  };
}

export interface SharedStatsSection extends Struct.ComponentSchema {
  collectionName: 'components_shared_stats_sections';
  info: {
    description: 'Statistics section with multiple stats';
    displayName: 'Stats Section';
  };
  attributes: {
    stats: Schema.Attribute.Component<'shared.stat-item', true>;
  };
}

export interface SharedTestimonial extends Struct.ComponentSchema {
  collectionName: 'components_shared_testimonials';
  info: {
    description: 'Customer testimonial';
    displayName: 'Testimonial';
  };
  attributes: {
    author: Schema.Attribute.String & Schema.Attribute.Required;
    avatar: Schema.Attribute.Component<'shared.avatar', false>;
    position: Schema.Attribute.String & Schema.Attribute.Required;
    quote: Schema.Attribute.Text & Schema.Attribute.Required;
    rating: Schema.Attribute.Integer &
      Schema.Attribute.SetMinMax<
        {
          max: 5;
          min: 1;
        },
        number
      > &
      Schema.Attribute.DefaultTo<5>;
  };
}

export interface SharedTldOption extends Struct.ComponentSchema {
  collectionName: 'components_shared_tld_options';
  info: {
    description: 'Top-level domain option';
    displayName: 'TLD Option';
  };
  attributes: {
    label: Schema.Attribute.String & Schema.Attribute.Required;
    value: Schema.Attribute.String & Schema.Attribute.Required;
  };
}

export interface SharedTrustIndicator extends Struct.ComponentSchema {
  collectionName: 'components_shared_trust_indicators';
  info: {
    description: 'Trust indicator with icon, title and description';
    displayName: 'Trust Indicator';
  };
  attributes: {
    description: Schema.Attribute.Text & Schema.Attribute.Required;
    icon: Schema.Attribute.String & Schema.Attribute.Required;
    title: Schema.Attribute.String & Schema.Attribute.Required;
  };
}

declare module '@strapi/strapi' {
  export module Public {
    export interface ComponentSchemas {
      'sections.company-logos': SectionsCompanyLogos;
      'sections.domain-search': SectionsDomainSearch;
      'sections.enhanced-cta': SectionsEnhancedCta;
      'sections.google-workspace': SectionsGoogleWorkspace;
      'sections.hero-section': SectionsHeroSection;
      'sections.pricing-section': SectionsPricingSection;
      'sections.services-section': SectionsServicesSection;
      'sections.testimonials': SectionsTestimonials;
      'sections.why-choose-us': SectionsWhyChooseUs;
      'shared.avatar': SharedAvatar;
      'shared.button': SharedButton;
      'shared.company-logo': SharedCompanyLogo;
      'shared.feature-card': SharedFeatureCard;
      'shared.feature-item': SharedFeatureItem;
      'shared.final-cta': SharedFinalCta;
      'shared.overall-rating': SharedOverallRating;
      'shared.pricing-plan': SharedPricingPlan;
      'shared.seo': SharedSeo;
      'shared.service-card': SharedServiceCard;
      'shared.social-proof': SharedSocialProof;
      'shared.stat-item': SharedStatItem;
      'shared.stats-section': SharedStatsSection;
      'shared.testimonial': SharedTestimonial;
      'shared.tld-option': SharedTldOption;
      'shared.trust-indicator': SharedTrustIndicator;
    }
  }
}
