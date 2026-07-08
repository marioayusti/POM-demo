# frozen_string_literal: true

# Single switch that decides which page-object set the specs drive.
# The spec files never reference Legacy:: or Modern:: directly — they ask
# this module, so swapping the front-end is a one-line ENV change:
#
#   FRONTEND=legacy rspec   (default)
#   FRONTEND=modern rspec
module Pages
  def self.front_end
    ENV.fetch('FRONTEND', 'legacy') == 'modern' ? Modern::Pages : Legacy::Pages
  end
end
