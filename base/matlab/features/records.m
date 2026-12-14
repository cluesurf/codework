classdef Book
    properties (SetAccess = immutable)
        title (1,1) string
        pages (1,1) double
    end

    methods
        function obj = Book(title, pages)
            obj.title = title;
            obj.pages = pages;
        end

        function text = summary(obj)
            text = sprintf("%s (%d pages)", obj.title, obj.pages);
        end
    end
end
