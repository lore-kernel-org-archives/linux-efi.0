Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797892948;
	b=J0tj+Yedog3WE1KlKytZTBqZSIpQf4zcUbadAWbAc14Yxq76J2r7clogJOH0TS7ISBX+
	 oGeIVlCxhE+zG+TlDeY3dFLiWl7krFKxz9TM9Bmc1mmErjCaw+eBO9ZRXZ6/sqkEE0a3S
	 Jas+tEW/b2TqE/b0Y8VjgZjoF067PP8osYIKKI9eYULd678oeRAJE1qnj6uPcVcdBtKBY
	 a7duS7/0UzYf0+eLgFqUXGpOZI3dlr4jbeB2adnVhBtgcwCBLAtK5O8etlIpouBoEY3P0
	 GWI80Ph5B2aZfPkLv7jZKWfJ+HC0iT5iWNq+8UbuwKH1kjx51B9cQSrV9m+5WLFgJMQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892948;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vnrFl7rg9bBi1ekY8nVTt5DojdClWTq4Zvyk/py2eIg=;
	b=Px0FOtJoNMCGnCd1OCIvx5KrYaAuFaaauW4xU1844ru7rfVcl0Pi1I0X6L6rjUgrJ6XU
	 O7MwVyHFle3klZALlGNqavrlgcV/GCaM+wAVNDOAAgcBDPkEQTI+QNPOGyKWzuU/BK0Z5
	 3gvC1BBqhXijBHn+2BftiWNhlZvrpgwWiFdGf6HVuGxZR8VrUv/8IhdxApdw5YTCrD4IM
	 JfmApu8tDX1nrm/nqKrNi2RjP4vI0TwyOqXI8CsoIkGnJ6LwWYyc4jLcrK9jV5Vcw7Zzs
	 a80fRMGXvGXiOc1G19rrKjkzb/UG6N1XvUa9REZs0+EFx9BW+yZnzDHRw6GFuLdW2JA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b7YZssoo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B85C606A31A;
	Mon, 21 Dec 2026 22:42:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b7YZssoo
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797892947;
	b=F4Oexi3s2eR2poBKxK/7jOkU7Of8XytpvVtuuyzAyopArznmXeemG9QmicNfiHgmCFQ3
	 OiPhJ7oNTcefzsfN6wpl8YACHflMNiQHQ7K22W4gMOTLzY3xtwiJ4eMj1VB3NcMofj5gr
	 rBqcsBTFTBmpZ18uR4M6rLb+5fYZnNPhChj/2EA1S/v5TAsIf2MEKs4k/GolhJ9AepeXa
	 RcmOuzbXqD+hT3WYAh+5bxsnKuZQEXoqR5rdNmYS2hoTXo+lxO8A7Um4TfciyxTMb9o8m
	 LtYpPde2bZ9YlGKA3hsfSV5nptwyrcPisq55abSIxNzN52MfsQuhcgfBWzigHMeEY3A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797892947;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vnrFl7rg9bBi1ekY8nVTt5DojdClWTq4Zvyk/py2eIg=;
	b=gClRpczEMUmW+gMsL4FWY87QsQFTP0hsg6fewb45oxfsmPSuuzb7FjOyQ4WFbena+OhM
	 6dw/6z2SEYuPHM4L1TOPvZBaSjw3qIsQaJIZq2HeiAGDNcrL8hp5+AYxWy3rUGI6v8keJ
	 fWrx21mSqdGUQ6vflZSh3No9JoZFlYnJydVH5s1RpoaNsQtqY79cetSSFnuER46Fx130w
	 QUQeFZ7hyCvE3g+Z4lKg22j2NnozLfQcgZa5iJZrNv0obbtdeIK2iwytnazsInc24NjFU
	 y68v3aC0mlH8KaEhBQns8EliDyRmR/mXMVxAfqtJ0f3ptXpFch3y/pGAtaC+UFKZ0bQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 72E821F000D9;
	Mon, 21 Dec 2026 22:42:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797892947;
	bh=vnrFl7rg9bBi1ekY8nVTt5DojdClWTq4Zvyk/py2eIg=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=b7YZssookub5GgYGSTZuxnPBCGExyZk6+dRCmdq15vPSrFfdhkgRgC5lJo7a5aBYr
	 MGS21LE8wbkLKyvB/0Z9+/VBHLSIbfFEkgAfdG2dUlf3noOiyCO1u2dC7Rj/DBj9BW
	 okGvx0uyjG45s0aSHk55ihECnVJ2nu9mBeHTazFuSX5jw8pnO3L7geLU9UNkJ2AU7h
	 w8wzO2BSBT4EyXrCT+yF3wT59VzUoechfsB2tYCkUUWeW9hPSiIgiZuVQ247o03A1a
	 HtagNQn77nXiQZ6yH3FDXYbe5RyJsZqlC1R2BRuT5Ovnz5hKrjYq15P+7qBgGn/Pk2
	 z2QoJJBh6S8iw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 00222564BD;
	Mon, 21 Dec 2026 22:42:26 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Mon, 21 Dec 2026 16:42:27 -0600
Subject: [PATCH v2] efi: pstore: Skip variable names that do not fit the
 read buffer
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
Message-Id: <20261221-kbug-l2405-v2-1-cad4488f5af0@illinois.edu>
X-B4-Tracking: v=1; b=H4sIAFKrKWsC/22NQQ6CMBBFr0JmbQ1ThRBX3sOwoNMpjBIgLSUaw
 t0tuHX5kvffXyGwFw5wy1bwvEiQcUigTxlQ1wwtK7GJQee6RI0X9TKxVb2+5oVyVcF5RSUZQ5A
 Gk2cn7yP2qH8conkyzXthNzoJ8+g/x9uCu/c3vKBC5UgjOmebhvgufS/DKOHMNkK9bdsXciW+A
 rkAAAA=
X-Change-ID: 20261213-kbug-l2405-f85e08c6cbbc
To: Ard Biesheuvel <ardb@kernel.org>
Cc: Kees Cook <kees@kernel.org>, Tony Luck <tony.luck@intel.com>, 
 "Guilherme G. Piccoli" <gpiccoli@igalia.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, linux-efi@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797892946; l=2236;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=nY7PEeFXUCQkhh/aSrKGX3lCvivcmwH3iFxN/fD8m2Q=;
 b=ueGdVP5wmYEsvjX7khkIr+qhiYbSvqkZF7ExRm8pEr2lELXI8B/Pr9TgQDxqXtGAG4+4pPaws
 YEEWHOH1D25BoWHOmlwQ+/zkTwYSQIIWy+SXwRVm69rn0dZlxD8Hj2I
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
unterminated. Ignore names that do not fit with their NUL, as names
that do not parse are ignored. pstore never writes such names, so only
variables created outside pstore are affected.

Found by a static analysis tool.

Fixes: 5ee9c198a420 ("efi: Add support for using efivars as a pstore backend")
Fixes: 859748255b43 ("efi: pstore: Omit efivars caching EFI varstore access layer")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
Changes in v2:
- Move the check into efi_pstore_read_func() (Ard)
- Add Fixes: 859748255b43 (Priyank)
- v1: https://lore.kernel.org/all/20261213-kbug-l2405-v1-1-fc211ffdaace@illinois.edu/

The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/firmware/efi/efi-pstore.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/firmware/efi/efi-pstore.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/firmware/efi/efi-pstore.c b/drivers/firmware/efi/efi-pstore.c
index a5db3534f0a6..140316f9e98d 100644
--- a/drivers/firmware/efi/efi-pstore.c
+++ b/drivers/firmware/efi/efi-pstore.c
@@ -90,6 +90,15 @@ static int efi_pstore_read_func(struct pstore_record *record,
 	unsigned int part;
 	u64 time;
 
+	/*
+	 * name[] is parsed as a C string, so ignore names that do not fit
+	 * with their NUL, like other names that do not parse.
+	 * efi_pstore_write() never creates such names.
+	 */
+	if (ucs2_strnlen(varname, DUMP_NAME_LEN) == DUMP_NAME_LEN ||
+	    ucs2_utf8size(varname) >= DUMP_NAME_LEN)
+		return 0;
+
 	ucs2_as_utf8(name, varname, DUMP_NAME_LEN);
 
 	if (sscanf(name, "dump-type%u-%u-%d-%llu-%c",

---
base-commit: 7c756181175d50200be487affa905e973f6cbaf5
change-id: 20261213-kbug-l2405-f85e08c6cbbc

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>


