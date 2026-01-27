#!/usr/bin/env node
/**
 * Extract GitHub repositories from SBOM files (CycloneDX or SPDX)
 * Usage: node extract-sbom-repos.js <sbom-file> [--filter-corporate] [--json]
 */

const fs = require('fs');
const path = require('path');

// Corporate orgs to filter out
const CORPORATE_ORGS = [
  'google', 'golang', 'microsoft', 'docker', 'containerd', 'kubernetes',
  'azure', 'aws', 'amazon', 'hashicorp', 'cloudflare', 'facebook', 'meta',
  'apple', 'ibm', 'oracle', 'vmware', 'redhat', 'grpc', 'prometheus',
  'opencontainers', 'moby', 'distribution', 'census-instrumentation',
  'open-telemetry', 'envoyproxy', 'cncf'
];

function extractGitHubRepo(component) {
  // Try name field (Go modules use github.com/owner/repo format)
  if (component.name) {
    const nameMatch = component.name.match(/github\.com\/([^\/]+\/[^\/]+)/);
    if (nameMatch) return nameMatch[1].replace(/\/v\d+$/, ''); // Remove version suffix
  }

  // Try purl field
  if (component.purl) {
    const purlMatch = component.purl.match(/github\.com[%2F\/]([^\/]+)[%2F\/]([^@\/]+)/i);
    if (purlMatch) return `${purlMatch[1]}/${purlMatch[2]}`;
  }

  // Try externalReferences (CycloneDX)
  if (component.externalReferences) {
    const vcsRef = component.externalReferences.find(r =>
      r.url?.includes('github.com') && (r.type === 'vcs' || r.type === 'website' || r.type === 'distribution')
    );
    if (vcsRef) {
      const match = vcsRef.url.match(/github\.com\/([^\/]+\/[^\/]+)/);
      if (match) return match[1].replace(/\.git$/, '');
    }
  }

  // Try externalRefs (SPDX)
  if (component.externalRefs) {
    const purlRef = component.externalRefs.find(r => r.referenceLocator?.includes('github.com'));
    if (purlRef) {
      const match = purlRef.referenceLocator.match(/github\.com[%2F\/]([^\/]+)[%2F\/]([^@\/]+)/i);
      if (match) return `${match[1]}/${match[2]}`;
    }
  }

  // Try homepage (SPDX)
  if (component.homepage?.includes('github.com')) {
    const match = component.homepage.match(/github\.com\/([^\/]+\/[^\/]+)/);
    if (match) return match[1].replace(/\.git$/, '');
  }

  return null;
}

function isCorporate(repo) {
  const owner = repo.split('/')[0].toLowerCase();
  return CORPORATE_ORGS.includes(owner);
}

function main() {
  const args = process.argv.slice(2);
  const filePath = args.find(a => !a.startsWith('--'));
  const filterCorporate = args.includes('--filter-corporate');
  const outputJson = args.includes('--json');

  if (!filePath) {
    console.error('Usage: node extract-sbom-repos.js <sbom-file> [--filter-corporate] [--json]');
    process.exit(1);
  }

  // Read and parse SBOM
  let sbom;
  try {
    sbom = JSON.parse(fs.readFileSync(filePath, 'utf8'));
  } catch (e) {
    console.error(`Error reading file: ${e.message}`);
    process.exit(1);
  }

  // Detect format and get components
  let components = [];
  let format = 'unknown';

  if (sbom.components) {
    format = 'CycloneDX';
    components = sbom.components;
  } else if (sbom.packages) {
    format = 'SPDX';
    components = sbom.packages;
  } else {
    console.error('Unknown SBOM format (expected CycloneDX or SPDX)');
    process.exit(1);
  }

  // Extract repos
  const repoSet = new Set();
  const repoDetails = [];

  for (const comp of components) {
    const repo = extractGitHubRepo(comp);
    if (repo && !repoSet.has(repo)) {
      repoSet.add(repo);
      repoDetails.push({
        repo,
        name: comp.name,
        version: comp.version || comp.versionInfo,
        corporate: isCorporate(repo)
      });
    }
  }

  // Filter if requested
  let finalRepos = repoDetails;
  if (filterCorporate) {
    finalRepos = repoDetails.filter(r => !r.corporate);
  }

  // Output
  if (outputJson) {
    console.log(JSON.stringify({
      format,
      totalComponents: components.length,
      totalRepos: repoDetails.length,
      corporateRepos: repoDetails.filter(r => r.corporate).length,
      communityRepos: repoDetails.filter(r => !r.corporate).length,
      repos: finalRepos
    }, null, 2));
  } else {
    console.log(`Format: ${format}`);
    console.log(`Total components: ${components.length}`);
    console.log(`GitHub repos found: ${repoDetails.length}`);
    console.log(`  Corporate: ${repoDetails.filter(r => r.corporate).length}`);
    console.log(`  Community: ${repoDetails.filter(r => !r.corporate).length}`);
    console.log('');

    if (filterCorporate) {
      console.log('Community repos (excluding corporate):');
    } else {
      console.log('All repos:');
    }
    console.log('');

    for (const r of finalRepos) {
      const tag = r.corporate ? ' [corporate]' : '';
      console.log(`${r.repo}${tag}`);
    }
  }
}

main();
