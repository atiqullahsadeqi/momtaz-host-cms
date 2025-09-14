/**
 * `homepage-populate` middleware
 */

import type { Core } from '@strapi/strapi';

const populate = {
    heroSection: {
      populate: {
        primaryCta: 'true',
        secondaryCta: 'true',
        heroImage: 'true',
        socialProof: { populate: { avatars: 'true' } }
      }
    },
    companyLogos: {
      populate: {
        logos: {
          populate: {
            logo: true
          }
        }
      }
    },
    servicesSection: {
      populate: {
        services: true
      }
    },
    pricingSection: {
      populate: {
        plans: {
          populate: {
            features: true,
            ctaButton: true
          }
        },
        ctaButton: true
      }
    },
    whyChooseUs: {
      populate: {
        features: true,
        stats: {
          populate: {
            stats: true
          }
        }
      }
    },
    googleWorkspace: {
      populate: {
        image: true,
        features: true,
        primaryCta: true,
        secondaryCta: true
      }
    },
    testimonials: {
      populate: {
        testimonials: {
          populate: {
            avatar: true
          }
        },
        overallRating: true
      }
    },
    enhancedCta: {
      populate: {
        primaryCta: true,
        secondaryCta: true,
        trustIndicators: true,
        finalCta: {
        populate: {
          primaryCta: true,
          secondaryCta: true
        }
      }
      }
    },
    seo: {
      populate: {
        ogImage: true
      }
    }
  }

export default (config, { strapi }: { strapi: Core.Strapi }) => {
  // Add your own logic here.
  return async (ctx, next) => {
    console.dir(ctx.query, {depth: null});
    ctx.query.populate = populate;
    strapi.log.info('In homepage-populate middleware.');

    await next();
  };
};
