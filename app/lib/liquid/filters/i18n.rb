module Liquid
  module Filters
    module I18n
      def translate_date(date, format = nil)
        options = { locale: default_locale }
        options[:format] = format if format
        ::I18n.l(date, **options)
      end

      def translate_date_range(first_date, last_date, day_format, full_format)
        same_month = first_date.year == last_date.year && first_date.month == last_date.month
        first = translate_date(first_date, same_month ? day_format : full_format)
        last = translate_date(last_date, full_format)
        same_month ? "#{first}-#{last}" : "#{first} – #{last}"
      end

      def translate(input, force_locale = nil)
        options = {}

        options[:locale] = force_locale || default_locale

        ::I18n.t(input, **options)
      end

      private

      def default_locale
        @context.registers[:locale].handle
      end
    end
  end
end
