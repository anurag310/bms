import { app } from './app';
import { swaggerDocs } from './swagger';

const port = process.env.PORT || 4003;
const url = `http://localhost:${port}`;
swaggerDocs(app, Number(port));
app.listen(port, () => {
  console.log('Booking service listening on', url);
});
