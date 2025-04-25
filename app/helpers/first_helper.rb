module FirstHelper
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
      end;
      def subdomain_risk_class(subdomain)
        case subdomain
        when /admin|login|secure/i then 'subdomain-high-risk'
        when /dev|test|staging/i then 'subdomain-medium-risk'
        when /internal|private|backup/i then 'subdomain-low-risk'
        else ''
        end
      end;
      def recommendation_icon(category)
        case category
        when "critical" then "fas fa-skull"
        when "important" then "fas fa-exclamation-circle"
        when "best-practice" then "fas fa-check-circle"
        else "fas fa-lightbulb"
        end
      end
end
