from sage.categories.category import Category
from sage.categories.sets_cat import Sets
from sage.structure.element import Element
from sage.structure.parent import Parent

class Formatting(Category):
    def super_categories(self):
        return [Sets()]
    class ElementMethods:
        def shouted(self):
            return f"{str(self).upper()}!"

class TextElement(Element):
    def __init__(self, parent, value):
        self._value = value
        super().__init__(parent)
    def _repr_(self):
        return self._value

class TextStrings(Parent):
    Element = TextElement
    def __init__(self):
        super().__init__(category=Formatting())
    def _element_constructor_(self, value):
        return self.element_class(self, value)

strings = TextStrings()
assert (strings("hello").shouted(), strings("ready").shouted()) == ("HELLO!", "READY!")
