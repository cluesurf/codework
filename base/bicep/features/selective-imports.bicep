// Imports only min and max from stats.bicep; abs stays out of scope
import { min, max } from './stats.bicep'

output smallest int = min(3, 7)
output largest int = max(3, 7)
