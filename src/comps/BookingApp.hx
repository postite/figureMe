package comps;
import coconut.ui.View;
using Std;

class BookingApp extends View {
  @:attr var state:BookingState;

  function render() 
    return <div class="app-layout">
      <header>
        <h1>Réservation Studio</h1>
        <input type="date" 
          value={DateTools.format(Date.fromTime(state.selectedDate), "%Y-%m-%d")} 
          onchange={e -> updateDate(untyped (e.target).value)} />
      </header>
      <main>
      <switch{state.slots}>
    <case {Loading} > <p>Loading...</p>
    <case {Failed(f)} >  <p>Une erreur est survenue.</p>
    <case {Done(slots)} >
         <SlotPicker 
          slots={slots} 
          onBook={(slot, duration) -> handleBooking(slot, duration)} 
        />
     </switch>
      </main>
    </div>
  ;

 

  function getDuration(slot:model.Types.Slot) {
    return (slot.end.getTime() - slot.start.getTime()) / 60000;

  }

  function updateDate(val:String) {
    state.selectedDate = Date.fromString(val).getTime();
    state.refresh();
  }
function handleBooking(slot:model.Types.Slot, duration:Int) {
        trace('Tentative de réservation pour : ' + slot.start);

    state.book(slot);
}


}