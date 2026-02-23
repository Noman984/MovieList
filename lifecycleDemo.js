import { LightningElement, api, track } from 'lwc';

export default class lifecycleDemo extends LightningElement {

    // API property
    @api componentName = 'Lifecycle Demo Component';

    // Reactive property
    @track counter = 0;

    // Normal property
    message = 'Component is loading...';

    intervalId; // used for cleanup example

    // 1️⃣ CONSTRUCTOR
    constructor() {
        super();
        console.log('1. Constructor called');

        // DO:
        // Initialize properties
        this.message = 'Constructor executed';

        // DON'T:
        // ❌ Do not access DOM here
        // ❌ Do not call Apex
    }

    // 2️⃣ CONNECTED CALLBACK
    connectedCallback() {
        console.log('2. ConnectedCallback called');

        // Called when component inserted into DOM

        this.message = 'Component connected to DOM';

        // Example: start interval
        this.intervalId = setInterval(() => {
            console.log('Running interval...');
        }, 5000);

        // Good place for:
        // ✅ Call Apex
        // ✅ Subscribe to LMS
        // ✅ Fetch data
    }

    // 3️⃣ RENDERED CALLBACK
    renderedCallback() {
        console.log('3. RenderedCallback called');

        // Called AFTER every render

        // Use flag to prevent infinite loop
        if (!this.hasRendered) {
            this.hasRendered = true;

            console.log('DOM is ready');

            // Safe place to access DOM
            const element = this.template.querySelector('p');
            console.log('DOM Element:', element);
        }
    }

    // 4️⃣ RENDER()
    render() {
        console.log('4. Render method called');

        // Rarely used
        // Used when switching between multiple templates

        return super.render();
    }

    // Button click handler
    handleClick() {
        this.counter++;

        // This will trigger re-render
        this.message = 'Counter updated!';
    }

    // 5️⃣ ERROR CALLBACK
    errorCallback(error, stack) {
        console.error('5. ErrorCallback triggered');
        console.error('Error:', error);
        console.error('Stack:', stack);

        this.message = 'Something went wrong!';
    }

    // 6️⃣ DISCONNECTED CALLBACK
    disconnectedCallback() {
        console.log('6. DisconnectedCallback called');

        // Cleanup work
        clearInterval(this.intervalId);

        console.log('Interval cleared');
    }
}
