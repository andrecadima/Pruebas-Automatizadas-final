module DemoblazeDemo
  def pause_for_demo(seconds = @demo_pause_seconds)
    sleep(seconds) if @demo_pause_seconds&.positive? && seconds&.positive?
  end
end

World(DemoblazeDemo)

demo_tags = '@demo or @demo_extra'

Before(demo_tags) do
  @demo_pause_seconds = Float(ENV.fetch('DEMO_PAUSE_SECONDS', '0'), exception: false)
end

AfterStep(demo_tags) do
  pause_for_demo
end

After(demo_tags) do
  final_pause = Float(ENV.fetch('DEMO_FINAL_SECONDS', ''), exception: false)
  pause_for_demo(final_pause || @demo_pause_seconds.to_f * 2)
end
