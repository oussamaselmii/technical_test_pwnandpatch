class FirstController < ApplicationController
  helper_method :task_icon if respond_to?(:helper_method)

  def welcome
    
    @report_data = {
      title: "Threats Report",
      created_at: Time.now - 2.days,
      updated_at: Time.now,
      executive_summary: {
        overview: "This report gives a summary of recent cyber activity targeting our infrastructure.",
        targets_scope: "pwnandpatch.com",
        high_level_findings: "We discovered 8 subdomains, identified 5 exposed assets, and uncovered 3 leaked credential sets."
      },
      report_metadata: {
        report_version: "v1.2",
        generated_by: "Oktoboot.tn",
        generated_at: Time.now.strftime("%Y-%m-%d %H:%M")
      },
      risk_assessment: {
        high_risks: [
          "Publicly exposed database with no authentication",
          "Sensitive API keys found in public repos"
        ],
        medium_risks: [
          "Directory listing enabled on public web server",
          "Outdated WordPress plugin detected"
        ],
        info_risks: [
          "Domain uses outdated SSL certificate",
          "Publicly accessible changelog file found"
        ]
      },

      recommendations: {
        critical: [
          { area: "Database Security", recommendation: "Restrict access using authentication and firewall rules." },
          { area: "Source Code Hygiene", recommendation: "Remove hardcoded credentials from all repositories." }
        ],
        important: [
          { area: "Web Server Config", recommendation: "Disable directory listing on all servers." },
          { area: "Software Updates", recommendation: "Update all third-party plugins regularly." }
        ],
        best_practice: [
          { area: "SSL Certificates", recommendation: "Renew SSL certificates before expiry to maintain trust." },
          { area: "Documentation", recommendation: "Avoid exposing version details in changelogs." }
        ]
      },

      methodology: [
      { task: "DNS Record Enumeration", status: "completed", description: "Enumerated all DNS records using multiple resolvers." },
      { task: "WHOIS Enumeration", status: "completed", description: "Gathered domain registration details for ownership verification." },
      { task: "Subdomain Enumeration", status: "completed", description: "Identified active subdomains using passive and active techniques." },
      { task: "Assets Search", status: "completed", description: "Discovered exposed assets through search engines and passive sources." },
      { task: "Logstealers Search", status: "completed", description: "Searched for compromised credentials leaked by logstealers." },
      { task: "Search Leaks", status: "in_progress", description: "Currently scanning data breaches and dark web sources." },
      { task: "Process Found Files", status: "pending", description: "Files identified but not yet analyzed for sensitive content." },
      { task: "Certificate Fetching", status: "completed", description: "Fetched public certificates to identify additional subdomains." }
    ],
    findings: {
      metadata_public_files: {
          files: [
            { name: "backup.zip", url: "https://example.com/backup.zip" },
            { name: "credentials.txt", url: "https://example.com/credentials.txt" }
          ],
          sensitive_data: [
            "AWS Secret Key exposed in metadata",
            "Usernames found in file descriptions"
          ]
        },
      certificate_https: {
      certificates: [
        {
          common_name: "www.example.com",
          valid_from: "2023-01-01T00:00:00Z",
          valid_to: "2024-01-01T00:00:00Z"
        },
        {
          common_name: "api.example.com",
          valid_from: "2022-06-15T00:00:00Z",
          valid_to: "2023-06-15T00:00:00Z"
        },
        {
          common_name: "expired.example.com",
          valid_from: "2021-03-01T00:00:00Z",
          valid_to: "2022-03-01T00:00:00Z"
        }
      ]
    },
    
    exposed_assets: {
      shown: [
        {
          ip: "192.168.0.1",
          domain: "server.example.com",
          isp: "ExampleISP",
          risk_level: "High",
          open_ports: [
            {
              port: 443,
              module: "nginx",
              version: "1.18.0",
              ssl: [
                {
                  common_name: "server.example.com",
                  issuer: "Let's Encrypt Authority X3",
                  versions: "TLS 1.2"
                }
              ]
            },
            {
              port: 80,
              module: "apache",
              version: nil,
              ssl: nil
            }
          ],
          vulnerabilities: [
            {
              title: "Outdated Apache Server",
              severity: "High",
              cvss: "7.5",
              description: "This version of Apache is known to have multiple vulnerabilities."
            },
            {
              title: "Weak SSL Configuration",
              severity: "Medium",
              cvss: "5.0",
              description: "The server accepts SSLv3, which is insecure."
            }
          ],
          recommendation: "Update the web server software and disable deprecated SSL protocols."
        }
      ],
      note: "Additional exposed assets are available in the full report."
    },
    data_leaks_and_breaches: {
      logstealer_leaks: {
        total: 2,
        shown: [
          { email: "user1@example.com", password: "pass123", source: "RedLine" },
          { email: "user2@example.com", password: "qwerty", source: "Racoon" }
        ]
      },
      public_leaks: {
        total: 1,
        shown: [
          { email: "admin@example.com", password: "admin123", source: "Collection #1" }
        ]
      },
      combo_leaks: {
        total: 0,
        shown: []
      }
    },
    domain_dns_intelligence: {
      domains: 3,
      dns_records_summary: {
        ns_records_info: [
          { name: "ns1.example.com", ip: "192.0.2.1" },
          { name: "ns2.example.com", ip: "192.0.2.2" }
        ],
        ns_note: "The nameservers are hosted on separate IP ranges.",
        mx_records_info: [
          { name: "mx1.example.com", ip: "192.0.2.10" },
          { name: "mx2.example.com", ip: "192.0.2.11" }
        ],
        mx_note: "MX records point to reputable mail servers with no signs of spoofing."
      },
      whois_info_shown: [
        { domain: "example.com", registrar: "GoDaddy", created_on: "2010-05-10", updated_on: "2023-04-22" },
        { domain: "sub.example.com", registrar: "Namecheap", created_on: "2017-08-17", updated_on: "2022-10-05" }
      ]
    },
    whois_records: [
      {
        domain_name: "example.com",
        registrar: "Namecheap",
        creation_date: "2010-05-01",
        updated_date: "2023-05-01",
        expiration_date: "2026-05-01"
      },
      # ...
    ],
    network_infrastructure: {
      asn_count: 3,
      shared_hosting_summary: {
        hosts: [
          {
            domain: "site1.com",
            shared_with: ["site2.com", "site3.com"],
            shared_with_truncated: true
          }
        ],
        note: "Some hosts are sharing infrastructure"
      }
    },
    subdomain_enumeration: {
      total_found: 10,
      shown: [
        "admin.example.com",
        "test.example.com",
        "api.example.com",
        "login.example.org"
      ],
      note: "Only a subset is shown here"
    }
   
    }
    };
    respond_to do |format|
      format.html
      format.pdf do
        render pdf: "page_welcome",
               template: "first/welcome",
               formats: [:html],
               layout: 'pdf' 
      end
    end
  end
  private

  def task_icon(task_name)
    case task_name.to_s
    when /DNS|WHOIS|Domain/
      "fas fa-globe-americas"
    when /ASN|Network|Infrastructure|Hosting/
      "fas fa-network-wired"
    when /Subdomain|Discovery|File Scraper/
      "fas fa-search"
    when /Assets/
      "fas fa-server"
    when /Leak|Logstealers|Combo/
      "fas fa-shield-alt"
    when /Employee|Organization/
      "fas fa-users"
    when /Process|Analysis/
      "fas fa-chart-pie"
    else
      "fas fa-tasks"
    end
  end
end
