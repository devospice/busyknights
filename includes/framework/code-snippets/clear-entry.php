<?php
	// Toggles the cleared flag on one entry (not the whole transaction), so each entry of a
	// transaction can clear on its own, e.g. one artist's check out of a batch of check payments.
	$entryId = (int)$_POST["id"];
	$isCleared = $cdb->real_escape_string($_POST["cleared"]);
	$msg = "";

	if ($isCleared == true) {
		$newClearValue = "FALSE";
	} else {
		$newClearValue = "TRUE";
	}

	$clearSQL = sprintf("UPDATE %s SET cleared = %s WHERE id = '%s'", $_SESSION["entriesTable"], $newClearValue, $entryId);
	$result = runSQL($clearSQL, $cdb);
	if ($result == true) {
		$msg .= ($newClearValue == "TRUE") ? "Entry is cleared.<br>" : "Entry is not cleared.<br>";
	} else {
		$msg .= sprintf("<p class=\"alert\">There was an error clearing the entry: %s</p>", $cdb->error);
	}


?>
