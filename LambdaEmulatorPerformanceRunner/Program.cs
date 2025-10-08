int iters=50;

if (args.Length > 0)
{
    iters = Int32.Parse(args[0]);
}


// string net8ImageName = "lambda-coldstart-issue:net8.0";
// Console.WriteLine("Building image for .NET 8.0");
// ProcessorWrapper.BuildLambdaImage("net8.0", net8ImageName);

// string net9ImageName = "lambda-coldstart-issue:net9.0";
// Console.WriteLine("Building image for .NET 9.0");
// ProcessorWrapper.BuildLambdaImage("net9.0", net9ImageName);

string net10ImageName = "lambda-coldstart-issue:net10.0";
// Console.WriteLine("Building image for .NET 10.0");
// ProcessorWrapper.BuildLambdaImage("net10.0", net10ImageName);

string patch = "1.24466.2";

if (args.Length > 1)
{
    patch = args[1];
}
// patch = "1.24423.8";
// patch = "1.24501.8";
// patch = "1.24473.1";
// patch = "1.24477.1";
// patch = "1.24564.8";


Console.WriteLine($"Running {iters} iterations of {patch}");

string patchImageName = $"lambda-coldstart-issue:net10.0-{patch}";
// Console.WriteLine("Building image for patch 1.24564.8");
// ProcessorWrapper.BuildLambdaImage("net10.0-1.24564.8", patchImageName);

// Console.WriteLine("Running .NET 8");
// var (p20NET8, p50NET8, P80NET8) = ComputeP80(net8ImageName);

// Console.WriteLine("Running .NET 9");
// var (p20NET9, p50NET9, P80NET9) = ComputeP80(net9ImageName);

Console.WriteLine($"Running patch {patch}");
var (p20patch, p50patch, P80patch) = ComputeP80(patchImageName);

// Console.WriteLine("Running .NET 10");
// var (p20NET10, p50NET10, P80NET10) = ComputeP80(net10ImageName);


// Console.WriteLine("P20 .NET  8: " + p20NET8);
// Console.WriteLine("P50 .NET  8: " + p50NET8);
// Console.WriteLine("P80 .NET  8: " + P80NET8);

// Console.WriteLine("P20 .NET  9: " + p20NET9);
// Console.WriteLine("P50 .NET  9: " + p50NET9);
// Console.WriteLine("P80 .NET  9: " + P80NET9);

// Console.WriteLine("P20 .NET 10: " + p20NET10);
// Console.WriteLine("P50 .NET 10: " + p50NET10);
// Console.WriteLine("P80 .NET 10: " + P80NET10);

Console.WriteLine($"P20 Patch {patch}: " + p20patch);
Console.WriteLine($"P50 Patch {patch}: " + p50patch);
Console.WriteLine($"P80 Patch {patch}: " + P80patch);

(double, double, double) ComputeP80(string imageName)
{
    var durations = new List<double>();
    for(var i = 0; i < iters; i++)
    {
        Console.WriteLine("\tIteration: " + i);
        try
        {
            var duration = ProcessorWrapper.RunDockerImageUntilBilledDuration(imageName);
            durations.Add(duration);
        }
        catch (Exception ex)
        {
            Console.WriteLine("Error during execution: " + ex.Message);
            ProcessorWrapper.KillContainer(); // Double check container is killed
            Thread.Sleep(2000); // Wait a bit before retrying to see if maybe the container and port mapping took longer to clean up.
            i--; // retry this iteration
        }

 //       ProcessorWrapper.KillContainer();
  //      Thread.Sleep(5000);
    }

    var p20 = Percentile(durations, .2);
    var p50 = Percentile(durations, .5);
    var p80 = Percentile(durations, .8);
    return (p20, p50, p80);
}

static double Percentile(List<double> sequence, double percentile)
{
    if (sequence == null || sequence.Count == 0)
        throw new InvalidOperationException("Sequence contains no elements.");

    var ordered = sequence.OrderBy(x => x).ToList();
    double position = (ordered.Count + 1) * percentile;
    int index = (int)position;

    if (index < 1)
        return ordered[0];
    if (index >= ordered.Count)
        return ordered[ordered.Count - 1];

    double fraction = position - index;
    return ordered[index - 1] + fraction * (ordered[index] - ordered[index - 1]);
}
