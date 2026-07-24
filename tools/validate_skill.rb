#!/usr/bin/env ruby

require "yaml"

root = File.expand_path("../skills/workbuddy-daily-checkin", __dir__)
skill_path = File.join(root, "SKILL.md")
metadata_path = File.join(root, "agents/openai.yaml")

abort("Missing SKILL.md") unless File.file?(skill_path)
abort("Missing agents/openai.yaml") unless File.file?(metadata_path)

content = File.read(skill_path, encoding: "UTF-8")
frontmatter = content.match(/\A---\n(.*?)\n---\n/m)
abort("Invalid SKILL.md frontmatter") unless frontmatter

skill = YAML.safe_load(frontmatter[1])
abort("Invalid skill name") unless skill["name"] == "workbuddy-daily-checkin"
abort("Missing skill description") unless skill["description"].is_a?(String) &&
                                          !skill["description"].strip.empty?
abort("Unexpected frontmatter keys") unless skill.keys.sort == %w[description name]

metadata = YAML.safe_load(File.read(metadata_path, encoding: "UTF-8"))
interface = metadata.fetch("interface", {})
abort("Missing display_name") if interface["display_name"].to_s.empty?
abort("Invalid short_description") unless (25..64).cover?(
  interface["short_description"].to_s.length
)
abort("default_prompt must invoke the Skill") unless interface[
  "default_prompt"
].to_s.include?("$workbuddy-daily-checkin")

files = Dir.glob(File.join(root, "**/*"), File::FNM_DOTMATCH)
           .select { |path| File.file?(path) }
           .map { |path| path.delete_prefix("#{root}/") }
           .sort
expected = ["SKILL.md", "agents/openai.yaml"]
abort("Unexpected Skill files: #{files.inspect}") unless files == expected

puts "Skill package is valid."
