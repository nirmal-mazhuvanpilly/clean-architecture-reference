mixin SampleUpdateRequestFormBaseValidator<TState, TError, TCreateState> {
  TError validate(TState state, TCreateState createState);
}
