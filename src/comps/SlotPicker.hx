package comps;
import coconut.ui.View;
import model.Types;
using Std;
using tink.pure.List;
class SlotPicker extends View {
  @:attr var slots:List<Slot>;
  @:attr var onBook:(slot:Slot, duration:Int) -> Void;

  // État local : quel slot est en train d'être configuré ?
  @:state var selectedSlot:Slot = null;
  @:state var requestedDuration:Int = 60; // En minutes

  function render() 
    <div class="booking-ui">
      <div class="slots-grid">
        <for {s in slots}>
          <button 
            class={["slot-item", selectedSlot == s ? "active" : ""]} 
            onclick={selectedSlot = s}>
            {formatTime(s.start)} - {formatTime(s.end)}
          </button>
        </for>
      </div>

      <if {selectedSlot != null}>
        <div class="config-panel">
          <h3>Réserver pour le {formatDate(selectedSlot.start)}</h3>
          <div class="control">
            <label>Durée : {requestedDuration} min</label>
            <input 
              type="range" 
              min="30" 
              max={getMaxDuration(selectedSlot).string()} 
              step="30"
              value={requestedDuration.string()}
              oninput={e -> requestedDuration = Std.parseInt(untyped(e.target).value)} 
            />
          </div>
          <button class="confirm-btn" onclick={onBook(selectedSlot, requestedDuration)}>
            Confirmer la réservation
          </button>
          <button class="cancel-btn" onclick={selectedSlot = null}>Annuler</button>
        </div>
      </if>
    </div>
  ;


   function formatTime(date:Date) {
    return DateTools.format(date, "%H:%M");
  }

   function formatDate(date:Date) {
    return DateTools.format(date, "%Y-%m-%d");
  }

  function getMaxDuration(s:Slot):Int {
    return Std.int((s.end.getTime() - s.start.getTime()) / (1000 * 60));
  }
}