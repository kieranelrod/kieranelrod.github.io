# Exposes git commit dates to templates, so "last updated" stays accurate
# without manual edits:
#   site.git_updated            -> date of the latest commit in the repo
#   site.git_dates["<path>"]    -> date of the latest commit touching <path>
# Requires full git history in CI (actions/checkout with fetch-depth: 0).
require "time"

module GitDates
  def self.date_for(source, path = nil)
    cmd = ["git", "-C", source, "log", "-1", "--format=%cI"]
    cmd += ["--", path] if path
    out = IO.popen(cmd, err: File::NULL, &:read).to_s.strip
    out.empty? ? Time.now : Time.parse(out)
  rescue StandardError
    Time.now
  end

  class Generator < Jekyll::Generator
    priority :highest

    def generate(site)
      site.config["git_updated"] = GitDates.date_for(site.source)
      paths = (site.config["cv"] || {}).values
      site.config["git_dates"] = paths.to_h { |p| [p, GitDates.date_for(site.source, p)] }
    end
  end
end
