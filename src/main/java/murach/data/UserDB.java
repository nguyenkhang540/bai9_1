package murach.data;

import murach.business.User;

import java.io.BufferedWriter;
import java.io.IOException;
import java.nio.file.*;

public class UserDB {
    public static void insert(User user, String filePath) throws IOException {
        Path path = Paths.get(filePath);
        Files.createDirectories(path.getParent());

        try (BufferedWriter out = Files.newBufferedWriter(
                path,
                StandardOpenOption.CREATE,
                StandardOpenOption.APPEND)) {
            out.write(s(user.getFirstName())); out.write('\t');
            out.write(s(user.getLastName()));  out.write('\t');
            out.write(s(user.getEmail()));     out.newLine();
        }
    }
    private static String s(String v){ return v == null ? "" : v; }
}
