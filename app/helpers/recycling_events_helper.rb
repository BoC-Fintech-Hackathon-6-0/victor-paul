module RecyclingEventsHelper
  def monthly_recycling_chart_data(user)
    # Group by month
    if ActiveRecord::Base.connection.adapter_name == 'SQLite'
      monthly_totals = user.recycling_events
                           .group("strftime('%Y-%m', transaction_date)")
                           .sum(:amount)
    else
      monthly_totals = user.recycling_events
                           .group("DATE_TRUNC('month', transaction_date)")
                           .sum(:amount)
    end

    labels = monthly_totals.keys.map { |d| d.is_a?(String) ? d : d.strftime("%Y-%m") }
    data   = monthly_totals.values

    { labels: labels, data: data }  # return as Ruby hash, not JSON string
  end
end
