---
title: "Pattern Matching Systems with Curves"
date: 2026-12-28
draft: false
categories: ["reflection", "favorite"]
---

Years ago in a conversation with a coworker[^attribution] I was accidentally introduced to the concept of pattern matching systems[^system] with curves. I learned that equipped with an understanding of the most typical curve shapes that systems exhibit when plotted you can quickly understand the underlying characteristics and expected behavior of a system. These rules of thumb are a useful skill throughout life, but are particularly handy for a software engineer.

[^attribution]: Thanks Lann!

[^system]: I use the term "system" somewhat loosely here. While I tend to think of this as a form of "systems thinking", I'm not steeped enough in the "systems thinking" literature to definitively claim that.

I've expanded on the basics of what I was shown and developed it into the following framework. Throughout the post I'll sprinkle in practical examples and applications.

What does it mean to "plot" a system. I'm simply referring to visualizing with a graph how some aspect of a system behaves. For example you might plot the value of a compounding financial asset over time to see its growth trajectory. Or perhaps you're trying to understand how much load different customers generate on your servers so you would plot a histogram where the x-axis represents the load and the y-axis represents the percent of customers generating that load. Conveniently, these two examples represent the two common ways that systems are plotted: trends and distributions. The same system can be plotted in a multitude of ways including a mix of trends and distributions.

Trends show how a dependent variable \(y\) relates to an independent variable \(x\) as defined by a function \(y = f(x)\). Most commonly \(x\) is time, but it could be anything e.g. servers, people, etc.

Logarithmic, linear, polynomial, exponential, and logistic are the shapes that trends typically come in. Below is an example of a linear shaped trend.

![Earnings increase linearly by $25 per hour, reaching $200 after 8 hours.](/hours-worked.svg)

Distributions show the frequencies or probabilities of different values of a variable. The x-axis represents the possible value of the variable and the y-axis represents the frequency or probability of each value. Distributions are defined by [probability density functions](https://en.wikipedia.org/wiki/Probability_density_function) for continuous random variables and [probability mass functions](https://en.wikipedia.org/wiki/Probability_mass_function) for discrete random variables.

Normal, lognormal, pareto, and exponential are the shapes that distributions typically come in. Below is an example of a continuous lognormal shaped distribution.

![The continuous distribution of request latency peaks near 65 ms and trails off toward longer delays.](/request-latency.svg)

This is an example of a discrete pareto shaped distribution.

![In this example, 400 contributors made one commit, 50 made four commits, and 15 made nine commits.](/commits-per-contributor.svg)

Before we go over all the common shapes let's motivate why any of this matters. Pattern matching systems with curves allows you to:

- **Diagnose**: Validate a known theory of a system against observations.
- **Deduce**: Infer a theory of a system based on observations.
- **Extrapolate**: Predict behaviour beyond the existing observations.
- **Interpolate**: Predict between the existing observations.
- **Communicate**: Convey insights effectively to others. Shapes are compressed representations of the underlying system.
- **Summarize**: Accurately characterize observations with the correct summary statistics[^summary].

[^summary]: This is most applicable to distributions.

Pattern matching can be done forwards and backwards. Forwards is when you start with a theory of a system and then **diagnose** it with observed shapes. Backwards is when you start with some observed shapes and then **deduce** the theory of a system. Let's work through some examples to get a better understanding of all this.

Imagine you developed a new API endpoint that validates some text for inappropriate content.

Example 1: New API endpoint that validates some text. You expect it to be O(n) but observe O(2^n) behavior and discover a bug in the implementation (catastrophic backtracking).

- Forward pattern matching of trends **diagnose** the system
- Some kind of software system where there is a theoretical expected computational complexity but when plotted we observe something else
- Maybe it looks kind of exponential instead of linear and we can **extrapolate** that it will be an issue.
- We can **communicate** this to our team easily.

Example 2:

- Backward pattern matching of distributions to **deduce** the system
- Plots as normal
- **Summarize** as means and standard deviations.
- **Interpolate** how something you don't have data for yet will perform and communicate
- Some kind of real life business system or population thing

Example 3:

- Sales rep assignment round robin vs uncapped
- Consultancy designing bug bounty funding fixed or uncapped to encourage long tails
- Referral program where everyone can refer one person or they can share a referral link

- Backward pattern matching of distributions to **deduce** the system
- Plots twice once as pareto and and once as exponential. Decide to proceed with pareto for benefits of fat tail outcomes.
- What is an example of a system that would exhibit these two plots
- **Summarize** properly with percentiles.

Example 4:

- Forward pattern matching of trends to **diagnose** the system
- Plot is zero than step change then sawtoothing
- Could indicate a system with periodic garbage collection or batching events.

TODO: Use the sawtoothing GC example somewhere. Perhaps in more examples

TODO: Once you guess the shape it could be you can interpolate, extrapolate, notice if it changes shapes (maybe it is broken), figure out the right summary stats. Symmetric/normal averages and standard deviations help. Skewed rely on percentiles. Bimodal, analyze each mode separately. Infer the mechanism e.g. sawtoothing points to periodic behaviour like GC or batching, steps point towards to discrete events. Compress the info to simply communicate an idea to someone else.

TODO: Motivate why we care about this. Plot a system in a bunch of ways and from that we can identify the shapes and then back out how we expect the system to behave.

Now let's look at the common shapes that systems exhibit when plotted as trends and distributions.

## Common Trend Shapes

### Logarithmic

Also known as: Sublinear.
Equation: \(y = \log(x)\)
Software examples: CPU usage over time, memory allocation growth
Real-life examples: Learning curves, diminishing returns in economics

### Linear

Also known as: Proportional.
Equation: \(y = x\)
Software examples: Network throughput, disk I/O
Real-life examples: Distance traveled over time, salary growth with experience

### Polynomial

Also known as: Superlinear, power law.
Equation: \(y = x^k\) for \(k > 1\)
Software examples: Algorithmic complexity (e.g., sorting), database query growth
Real-life examples: Compound interest, population growth

### Exponential

Also known as: hockey stick
Equation: \(y = a^x\) for \(a > 1\)
Software examples: Viral content spread, exponential backoff in networking
Real-life examples: Bacterial growth, radioactive decay

### Logistic

Also known as: Sigmoid, S-curve.
Equation: \(y = \frac{1}{1 + e^{-x}}\)
Software examples: Adoption of new features, system load over time
Real-life examples: Population growth, technology adoption curves

## Common Distribution Shapes

### Normal

Also known as: Gaussian, bell curve.
Equation: \(y = \frac{1}{\sqrt{2 \pi \sigma^2}} e^{-\frac{(x - \mu)^2}{2 \sigma^2}}\)
Software examples: Response times, error rates
Real-life examples: Heights, test scores
Summary statistics: Mean, standard deviation

- Thin tails

### Lognormal

Also known as: Multiplicative log-normal.
Equation: \(y = \frac{1}{x \sqrt{2 \pi \sigma^2}} e^{-\frac{(\ln x - \mu)^2}{2 \sigma^2}}\)
Software examples: File sizes, latency distributions
Real-life examples: Income distributions, city populations
Summary statistics: Median

- Medium tails

### Pareto

Also known as: 80/20, power law.
Equation: \(y = \frac{\alpha x_m^\alpha}{x^{\alpha+1}}\) for \(x \ge x_m\) and \(\alpha > 0\)
Software examples: Web traffic, file downloads
Real-life examples: Wealth distribution, city sizes
Summary statistics: Percentiles

- Fat tails

### Exponential

Also known as: Memoryless, compounding.
Equation: \(y = \lambda e^{-\lambda x}\) for \(x \ge 0\) and \(\lambda > 0\)
Software examples: Time between events in a Poisson process, system failures
Real-life examples: Radioactive decay, waiting times between arrivals
Summary statistics: Percentiles

---

Go forth and pattern match!

TODO: Mention bonus trends like sawtooth and sinusoidal. Mention bonus trends like uniform. Mention bonus like universal scalability laws.

TODO: Growth vs decay of power law and exponentials

TODO: Edit graphs for consitency, clarity, and simplicity

TODO: For distirbutions show them overlapped (use different colors). Same for trends. Use different colors and be consistent with those colors from the very start.

TODO: Show equations for types like x^2, 2^x, x, log(x), etc.. Show probability distribution functions for distributions

TODO: Power law and exponential look deceptively similar besides tails and crossover points

TODO: For each explain the grouping of system (distrubtion vs growth), explain names, explain characteristics

TODO: Apply these mental models by mapping a grafana plot to one of these to understand the system

TODO: Apply by identifying a real life system and how it modesl to understand more about it.

TODO: Bell curves come from addition and independence and exponentials come from interdependence and multiplication

TODO: Group 1 is probability distributions (PDFs, histograms, frequency distrubutions). X-axis is measurement, Y-axis is frequency or probability. Area under curve must add up to 1
TODO: Group 2 is functional relationships (time series trends, response curves). X-axis is the independent variable (e.g. time) and Y-axis is the dependent variable (e.g. response). Area under curve does not have to add up to 1

TODO: Power law and exponential and logistic can look deceptively like each other at the beginning

TODO: Power law in distributions is zipfs law

TODO: For response curves there are unbounded and bounded functions

TODO: When a system was behaving in one model and switches to another model it often indicates an issue

TODO: Mention how we're ignoring constant values like in compsci big O notation and ignoring smaller polynomial values.

TODO: Search for TODOs and clean them up.

TODO: Ask agent to help me tighten up my terminology specifcally usage of curves and shapes and observations vs. observed shapes.

TODO: In some sense this post is basically just you can use math to determine things. But the high order bit is that you don't need to be exact and by just having a rough idea of the curves you can learn a lot

---

AI Trash below

# Distributions

## Normal (Gaussian)

- Also called bell curve
- Thin tails
- Arises from addition and independence

## Lognormal

- Subchild of normal
- Arises from multiplication and interdependence

## Power law / Pareto

- 80/20 rule
- Fat tails

## Exponential

- Hockey stick, compounding
- Arises from interdependence and multiplication

# Trends `y = f(x)`

## Logistic (S-curve, Sigmoid)

- S-shaped curve
- Starts with slow growth, then rapid growth, then saturation
- Common in population growth, adoption curves, and resource-limited systems
- Arises from feedback mechanisms and self-limiting processes

## Universal Scalability Law

- Basically Amdahl's Law with a coordination overhead penalty
- Models system scalability with increasing load
- Shows initial linear scaling, then diminishing returns, and eventual saturation
- Arises from contention and coordination overhead in parallel systems

## Sublinear/Logarithmic

- Growth that slows down as the independent variable increases
- Often modeled by logarithmic functions
- Common in diminishing returns scenarios and certain learning curves
- Arises from saturation effects and resource limitations

## Linear

- Straight line relationship between independent and dependent variables
- Constant rate of change
- Common in simple physical systems and idealized models
- Arises from proportionality and lack of feedback mechanisms

## Polynomial (power law cousin)

- General polynomial relationship between independent and dependent variables
- Rate of change varies according to the degree of the polynomial
- Common in various physical systems and curve fitting
- Arises from additive and multiplicative effects combined

## Exponential

- Exponential growth or decay relationship between independent and dependent variables
- Rate of change is proportional to the current value of the dependent variable
- Common in population growth, radioactive decay, and compound interest
- Arises from multiplicative processes and interdependence

## Diurnal sine wave

- Periodic oscillation with a 24-hour cycle
- Common in daily temperature variations, human activity patterns, and circadian rhythms
- Arises from Earth's rotation and regular environmental cycles

## Sawtooth waves

bonus

Other bonusess
