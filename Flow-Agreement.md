A flow agreement transfers value from one account to another over time in constant rate. It is the basic building block for [[real-time finance]].

A flow agreement has two parties involved: a sender and a receiver. The sender
sends a fixed rate of flow to the receiver. The rate could be measured per block,
per second or per month to support different use cases.

The sender is the party that initiate the agreement, but either sender
or receiver can terminate the agreement at any time.

Scalability
===========

Flow agreement is [[scalable|Super Agreement#scalability]].

## `f` function

```
f(sender, t) = -flow_rate * t
f(receiver, t) = flow_rate * t
f(sender, t) + f(receiver, t) = 0 # Always netted
```

## `g` function

```
g(currentFlowState, newFlow) = current_flow_rate + new_flow_rate => new_current_flow_rate
```

Time Units
----------

The flow can be defined per block.

The flow can be defined per second (hence per hour, per day), with the caveat of blocktime security risk and the problem of block confirmation numbers, it may be prudent to lower the precision to higher number or seconds, say 120 seconds.

The flow can be defined per month (hence per quarter, per year), in this case the balance function should become similar to `n * months + m * seconds_of_this_month` instead.

Negative flow
-------------

?? Should we support flow rate that is negative ??

This can enable some interesting feature for flow swap.

