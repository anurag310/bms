import { app } from './app';
const port = process.env.PORT || 4003;
app.listen(port, () => {
  console.log('Payment service listening on', port);
});
