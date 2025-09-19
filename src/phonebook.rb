class PhoneBook
    def initialize
      @entries = {}

    end

    def add(name, number, is_listed)
      if @entries.key?(name)
        return false
      end
      if number !~ /\d{3}-\d{3}-\d{4}/
        return false
      end
      if is_listed
        @entries.each do |x,y|
          entry_listed = y["is_listed"]
          entry_number = y["number"]
          if entry_listed and entry_number == number
            return false
          end
        end
      end
      entry = {"name" => name, "number" => number, "is_listed" => is_listed}
      @entries[name] = entry
      return true
    end

    def lookup(name)
        entry = @entries[name]
        if entry != nil and entry["is_listed"]
          return entry["number"]
        end
        return nil
    end

    def lookupByNum(number)
      @entries.each do |x,y|
        if y["number"] == number and y["is_listed"]
          return y["name"]
        end
      end
      return nil
    end

    def namesByAc(areacode)
      names = []
      @entries.each do |x,y|
        if y["number"].start_with?(areacode)
          names.append(x)
        end
      end
      return names
    end
end
