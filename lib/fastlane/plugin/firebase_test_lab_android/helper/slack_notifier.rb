require 'fastlane/action'
require 'fastlane_core/ui/ui'
require 'json'

module Fastlane
  module SlackNotifier
    def self.notify(slack_url, username, icon_url, pretext, message, success)
      slackArgs = Fastlane::ConfigurationHelper.parse(Fastlane::Actions::SlackAction, {
          slack_url: slack_url,
          username: username,
          icon_url: icon_url,
          pretext: pretext,
          message: message,
          success: success,
          default_payloads: [:git_branch, :git_author, :last_git_commit]
      })
      Fastlane::Actions::SlackAction.run(slackArgs)
    end
  end
end
