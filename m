Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797205790;
	b=0jABgQ1MVRaSrMRp/7zLBMH0UQhCUvlpDXArvseybsQi4ulXcaVn5+aHQgGbfiPXLdOP
	 tAE0SbQ+Rm7jnwsFthY0N4CSMPGag4rwvIQ/mNoEAQdTaOkW78twwOWErfAQ0m1bGg9fv
	 K080PmkdxxauntkwaM0ThirW3rn8nU7+gm97KISd4QrUXiwynIoPGDyHDoOzKtnmrRI3k
	 Pn2OkKDtQtIcDBuH2SXMB2W1KoW1RbJiJGgdT606WoUi3apevk1hvolIjKBI9QzIuk375
	 e7e9PPb8uNq0FJ0HTvstAOeTMvpJh0B/lcXRpE6mt0K+JikP90VVb7UwjCmOuOj6JFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797205790;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NMssM12qDb0pdTNR04TOS0ZEXX987Y0qsaQo2GZsxpA=;
	b=oS0HJHhhG9LmbMSZgGsVfd8GSRe9EqNYLYxc47X7OcEQGD9KLLvY0O4EDNftcuJZiUrF
	 4ekz/1lF3gLmBqRKLf2Cd4my7hamoNx9z9rArRjvz9D6Urei+PXKdk7JUy+Cmar1GZcfT
	 S17y1KdJx9Ra7OWSUTXLw+zyIBlkI8YAsoE8+Gep/+2uuKFyhbRXpmdP0nXCVV3uZ8dVz
	 efjteHf7PEzdbBeKTOnjsPuTBsZp6FQA6TvtAzm+TSw1+v5dlQjxGnAzL5kXngIjaYJqQ
	 xqthe8cwSALQdMOKMOxTGoJRPUdD7YHMLGbg6Wc8gYPYiLuRI1YffLnYgttgLM9bnVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Na6JClMj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD0DB606A31D;
	Sun, 13 Dec 2026 23:49:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Na6JClMj
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797205790;
	b=HPn1PN9Xp87PJlg3A4t978ODqAZjATozQERfWAw7aHUkAgQ8GakVER40hwGcEqcOpmql
	 QqUO/M3hPvs/i9DUD4KnEaN8Dhdg0v+HDPK6IjjPeupHX6iKWFt7/AZPRqU2QkL5QG59r
	 m0M7v08E8LXY2jupChG6G6lKzQlLEgxVBPdTRvT6uw2mAxyVWjF4qfJHltopMln7PUi8H
	 wtHHqTpe2zUWCaFYN7Ze1oAoAAlSXU/IUxcNAi9QqMdOhdniMbVtJpLI1zc/9Mtx99UgO
	 ghkuhIxpsAKCKvQ9UaBTgO0AhYRuHMvdngFGcnyfPIEnfPPoegz2gacCnE6K6ytuV+g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797205790;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NMssM12qDb0pdTNR04TOS0ZEXX987Y0qsaQo2GZsxpA=;
	b=QeG6dszAZguSYCAsBDzeHtmaZp1U2jQ2gwL3LFsNwlPImGrpIGmO4uzIbJvonX1UTPQS
	 3AKESX5x3lfycB2ZE2G4mw046p61tRbuS7KDA0OCuSzJD0z5DgAT0iAEnd6zIZZ2UdvBq
	 iIU9tKpNhDFA3pTbHYaatmy7cP5SQ5Bn3/FGJ4OEE8OcbNP24oTPylLCf6Ln223v5b9lW
	 tIDs24IOPbReh8MZqzrk0jVZNF0V54fve9dXA8oTPsw/YsIc5IftBVcfTZ1VgT4xZdMsH
	 4ht0Ht4PzQSEts4lHzIBxxuqscRg/S74SDL4BNx5ZzGTTDmnsZUU7hkJIr168yKENBA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1B2111F00936;
	Sun, 13 Dec 2026 23:49:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797205790;
	bh=NMssM12qDb0pdTNR04TOS0ZEXX987Y0qsaQo2GZsxpA=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Na6JClMjI74MWAp6xFuq+baUTstlAfjlwcOwygRY8WYYqKikE2xVLmvqPqVk8kT8u
	 trr1DFcTS7ZjeHsGdx0sakJsm8sU0ZS8x9qjSLyRqenFWkfUbQwgkRn6yQMOxNd7Yg
	 6QmQz1eU2pbJrVI7J4pURzb80VWestG4/e1GvlVWMWVSI31OPJAWAb75E1bNQss7OF
	 ARUMGEK9PmwO+taHdXC+HFpaLQ2X0rbJ9+WZYP3oix3CPsmmeeovAaeOvY9OgjZCgl
	 ALyUWEwBcl2gIMnw31MWK8boeuj1U8MEQ89Nxp2E4YYAvVWyNFuozfGME3ICnx4Bby
	 j51AR1RsT8PPg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9CBA453781;
	Sun, 13 Dec 2026 23:49:49 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Sun, 13 Dec 2026 17:49:50 -0600
Subject: [PATCH] efi: pstore: Skip variable names that do not fit the read
 buffer
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-kbug-l2405-v1-1-fc211ffdaace@illinois.edu>
X-B4-Tracking: v=1; b=H4sIAB0vH2sC/yXMTQ5AMBBA4avIrDVp6yfiKmKhYzAI0qpIxN0Vy
 2/x3gWOLJODMrrA0sGO1yVAxRHg0Cw9CW6DQUudK60SMRnfi1mnMhNdkZEsMEdjEEKwWer4/GZ
 V/dt5MxLu7wHu+wF9bYFcbgAAAA==
X-Change-ID: 20261213-kbug-l2405-f85e08c6cbbc
To: Ard Biesheuvel <ardb@kernel.org>
Cc: Kees Cook <kees@kernel.org>, Tony Luck <tony.luck@intel.com>, 
 "Guilherme G. Piccoli" <gpiccoli@igalia.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, linux-efi@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797205789; l=2062;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=11gs5L2sfmlop7/0zL7yvKngb9Kc4cbU8NsGipxCUKY=;
 b=qNvnOz5L61Djl1vT1IpuvSGEaBGWoNigheFW5is3wg9KGJPu2Vvvhb740FvU9wJ3O9wroJkgP
 076qyavVpiGDxtG7kz8H3h3ciRjwwQe25Xvbr2tLAf5ZvqsqOag2QHm
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

efi_pstore_read_func() converts an EFI variable name into a 66 byte
stack buffer with ucs2_as_utf8(). For names that fill the buffer the
result has no NUL terminator, so the sscanf() calls read past the
buffer for names with a long numeric tail, and record->priv is left
unterminated. Skip names that do not fit with their NUL. pstore never
writes such names, so only variables created outside pstore are
affected.

Found by a static analysis tool.

Fixes: 5ee9c198a420 ("efi: Add support for using efivars as a pstore backend")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/firmware/efi/efi-pstore.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/firmware/efi/efi-pstore.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/firmware/efi/efi-pstore.c b/drivers/firmware/efi/efi-pstore.c
index a5db3534f0a6..4928effc6b65 100644
--- a/drivers/firmware/efi/efi-pstore.c
+++ b/drivers/firmware/efi/efi-pstore.c
@@ -197,6 +197,17 @@ static ssize_t efi_pstore_read(struct pstore_record *record)
 		if (efi_guidcmp(guid, LINUX_EFI_CRASH_GUID))
 			continue;
 
+		/*
+		 * efi_pstore_read_func() parses the name as a C string from a
+		 * DUMP_NAME_LEN byte buffer. Skip names that do not fit there
+		 * with their terminating NUL; efi_pstore_write() never creates
+		 * such names. The ucs2_strnlen() check bounds the walk of
+		 * ucs2_utf8size() to the first DUMP_NAME_LEN characters.
+		 */
+		if (ucs2_strnlen(varname, DUMP_NAME_LEN) == DUMP_NAME_LEN ||
+		    ucs2_utf8size(varname) >= DUMP_NAME_LEN)
+			continue;
+
 		return efi_pstore_read_func(record, varname);
 	}
 }

---
base-commit: 7c756181175d50200be487affa905e973f6cbaf5
change-id: 20261213-kbug-l2405-f85e08c6cbbc

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>


