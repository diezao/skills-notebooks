# Feed a number variable some text

In `/root/lab/typed`{{exec}}:

1. Make sure the `tofu` command works.
2. Run a plan and give the variable `copies` the value `abc` on the command line. Read the error: OpenTofu stops before it changes anything. Save the error text into `/root/lab/result.txt`.
3. Run the plan again with `copies` set to `3` and notice what the output shows.

Tip: send the colourless output of step 2 to the file, for example with `-no-color` and a redirect that also keeps error messages.

Press **Check** when you are done.
