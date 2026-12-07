import java.util.LinkedHashMap;
import java.util.Map;
import edu.mit.csail.sdg.alloy4.A4Reporter;
import edu.mit.csail.sdg.ast.Command;
import edu.mit.csail.sdg.ast.Sig;
import edu.mit.csail.sdg.parser.CompModule;
import edu.mit.csail.sdg.parser.CompUtil;
import edu.mit.csail.sdg.translator.A4Options;
import edu.mit.csail.sdg.translator.A4Solution;
import edu.mit.csail.sdg.translator.TranslateAlloyToKodkod;

public class AlloyCheck {
  public static void main(String[] args) throws Exception {
    if (args.length < 1) {
      System.err.println("usage: AlloyCheck <model.als>");
      System.exit(2);
      return;
    }
    A4Options options = new A4Options();
    options.solver = A4Options.SatSolver.SAT4J; // pure-Java solver, headless friendly
    A4Reporter rep = new A4Reporter();
    Map<String,String> fc = new LinkedHashMap<String,String>();
    CompModule world = CompUtil.parseEverything_fromFile(rep, fc, args[0]);
    for (Command cmd : world.getAllCommands()) {
      System.out.println("----- command: " + cmd
          + (cmd.check ? "  [CHECK expect no cex]" : "  [RUN expect instance]"));
      A4Solution sol = TranslateAlloyToKodkod.execute_command(rep,
          world.getAllReachableSigs(), cmd, options);
      if (sol.satisfiable()) {
        if (cmd.check) {
          System.out.println("RESULT: cex found (assertion violated - logic bug in requirement)");
          printInstance(sol);
        } else {
          System.out.println("RESULT: instance found (SATISFIABLE)");
          printInstance(sol);
        }
      } else {
        if (cmd.check) {
          System.out.println("RESULT: no cex (assertion holds / UNSATISFIABLE)");
        } else {
          System.out.println("RESULT: no instance (UNSATISFIABLE - rules contradictory)");
        }
      }
    }
  }

  // Print only the meaningful relations, dropping the verbose integer/univ dump.
  private static void printInstance(A4Solution sol) {
    for (String line : sol.toString().split("\n")) {
      if (line.startsWith("integers=") || line.startsWith("Int=")
          || line.startsWith("univ=") || line.startsWith("String=")
          || line.startsWith("none=") || line.startsWith("seq/Int=")) {
        continue;
      }
      System.out.println(line);
    }
  }
}
