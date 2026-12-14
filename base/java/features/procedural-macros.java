import java.io.IOException;
import java.io.Writer;
import java.util.Set;
import javax.annotation.processing.AbstractProcessor;
import javax.annotation.processing.RoundEnvironment;
import javax.annotation.processing.SupportedAnnotationTypes;
import javax.lang.model.element.TypeElement;
import javax.lang.model.element.VariableElement;
import javax.lang.model.util.ElementFilter;

@SupportedAnnotationTypes("GenerateGetters")
public class ProceduralMacros extends AbstractProcessor {
    @Override
    public boolean process(Set<? extends TypeElement> annotations, RoundEnvironment round) {
        for (TypeElement type : ElementFilter.typesIn(round.getRootElements())) {
            StringBuilder methods = new StringBuilder();
            for (VariableElement field : ElementFilter.fieldsIn(type.getEnclosedElements())) {
                String name = field.getSimpleName().toString();
                String getter = "get" + Character.toUpperCase(name.charAt(0)) + name.substring(1);
                methods.append("public ").append(field.asType()).append(" ")
                    .append(getter).append("() { return this.").append(name).append("; }\n");
            }
            try (Writer writer = processingEnv.getFiler()
                    .createSourceFile(type.getSimpleName() + "Getters").openWriter()) {
                writer.write("class " + type.getSimpleName() + "Getters {\n" + methods + "}\n");
            } catch (IOException ignored) {}
        }
        return true;
    }
}
