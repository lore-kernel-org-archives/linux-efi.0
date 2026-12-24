Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798091201;
	b=a1BkyRNviUlv0i9iJVMvnN223rJiaMmNMhM8DZ7gZ0doRXEPOxvzqn5akFA5kbvSq/lf
	 9oXEmmBH8hhpS5rcV1sYIP4ObyYbEAdJnvSHxpBLbykw1zDVmcMcD0PFSb3nHx5CIYtbA
	 +hJyjLAkiOOg+frYBKSzHb3v2Y3bWwi/bJVWD6BiZq4/JUJ0g15dKY7i/FJMcKNw6FPJZ
	 vG1Zj7BIRoUxGVOrZKdG8cLZCi2PzdDQOliMetPQXwYYyxCeItJtPL5t5a/PV/2vVfU8G
	 x6JwVdRuseCIcusYNpx6gt6D5hySxvJovXi1iiiwrr3d8VqFmXIr3cr28NXV+x4zTlA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798091201;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jU708sfvFsuXc1e9cOe/pRqYNLUJwz6hlO2dDOf5dBo=;
	b=LhZ1C7dpxflUizyh5PcKKgueuVM5/l3ZUdy5UD/FVI9iXsd3FoBB7sXJl9SUCcfIn4Zr
	 km94gstESO6mVqVaV2bsWmoFEKYOUyF+oRZJlAjw548PQqJgZOU1bNEXeASa/mI3MNV5G
	 TiDuDt3Tdskjq7PCh66zRw/R+MfkBEoWpU+xQVCi62yJ2Vqe2cFOqJJsBOD25tp+Ny2uy
	 EDfXZXz8omtI4+IVeK5ukVPwKqDxJypyCiuuT+MjojQMf2l5OudVeaUtVnI/3SIUE/fDw
	 qNQPoYwvJaVqqDDABIPM8k/8jDMu7a8ob19rZ1jlZ2jrXGNo+wG+U1vnhblUVtZFtvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z48fL85O;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C235E606A31A;
	Thu, 24 Dec 2026 05:46:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z48fL85O
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798091201;
	b=Bc3FeKcR/Z3zoJ7FQNt3r7QsOTkup+k49oE5Ol7hYidF5OSBNJKa6m7BV3GNWemUkLi3
	 8B1d34wqociUBPuSyMyJ+sY7eqPZqKbEcEDzCryojggZ7xCYBHarTq2KSMWh3IH0QgPeY
	 PmJjfzVJgYxvNSi+hPDrmuYW+Jg3lv28dSekdPfql9sAYiuwqJQn3BT83/rDlRvWO7Yg3
	 9yIZj2PH7lNgOpwZRgCzUA+4fHUPAGP4HYVWREo/wVOH7lrXE1HNqb+4bMk/NAONFrHKs
	 2XDyX3+kFzuhTFwWnvbG1IonAcP2FDU3UIYk5/D2y/JbYFOUP18xNy2Lx8oldK5IPLw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798091201;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jU708sfvFsuXc1e9cOe/pRqYNLUJwz6hlO2dDOf5dBo=;
	b=QddjtOfXtkeqIlHCZR/Q5kkeXcX2JzUsil9Gutm4hkZmnxiw9bBjVCALMqJpBeQgMXJX
	 MfTqlm1a4UZy0mGw6lmFql+w95BLoFUyPco3kZC+pfuOovJ4AXyPxpIjidh3L+5pQWd+n
	 i825q5/b1JVlDBYV81MTh/62mMF/kpwQr69+tGSsPkKHzmRmcoY+xrVsIDPKJfAf4fvtu
	 HkHXYEdJH98slHbqA9rJbViEkRQtsNsWh/ow4lAgQCyXbHd9kQuufEe2yJWtvR5fZ1Ua6
	 TTVxsf5xR128SLqcYeOU2s9i6tJ5B6RVcvR+EDWGaQqmy6wqy24v2O9NlmDdjnzDuiA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E57501F000D9;
	Thu, 24 Dec 2026 05:46:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798091201;
	bh=jU708sfvFsuXc1e9cOe/pRqYNLUJwz6hlO2dDOf5dBo=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Z48fL85OJS853iktoUjsbt/tX0pA/CSwmYsjLnvj6N7JX/Z7oD6c3rKlRiv1pHXEP
	 uJz1AFsX00nIQR+397hQbr5sKLVDqS+62/IVABiZNkv87lGLzwzWKLQp+sohKk4gfV
	 s1eDdeSFCuYam2HJ1FpEY3YlyoQ5lpyYR23/NVVdJyasZsHYZxNB/xnki33vZwYplt
	 Naq2U+t2+E6ro/atFKaq0Wbu6YJCv/HRDP4EoG7T8fzgcxhYnBf7agk+14qQao5XDT
	 fPFS+bBfvNzL4i3JLp/I3jF9nubMjIywns+d2y83+15qvwotctNecLLUJMj5hyZF5P
	 1RcCVxYeFsv0g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 726DE5735C;
	Thu, 24 Dec 2026 05:46:40 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Wed, 23 Dec 2026 23:46:38 -0600
Subject: [PATCH v3] efi: pstore: Skip variable names that do not fit the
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
Message-Id: <20261223-kbug-l2405-v3-1-5c3d9dfe56dc@illinois.edu>
X-B4-Tracking: v=1; b=H4sIAL2xLGsC/22NywrCMBBFf6VkbSSTPgiu/A9xkcekjpZWkrYop
 f9uUjcqLg/cc+7CIgbCyA7FwgLOFGnoE5S7gtmL7lvk5BIzKWQDEkp+M1PLO1mJmntVo1C2scZ
 YloR7QE+PLXY6vzlO5op2zIW8uFAch/Dc3mbIu7/hGThwbyWA905ri0fqOuoHint0E8vtWX7YE
 r5smWyrXVUp5WvtxY+9rusLR4Mo5PcAAAA=
X-Change-ID: 20261213-kbug-l2405-f85e08c6cbbc
To: Ard Biesheuvel <ardb@kernel.org>
Cc: Kees Cook <kees@kernel.org>, Tony Luck <tony.luck@intel.com>, 
 "Guilherme G. Piccoli" <gpiccoli@igalia.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, linux-efi@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798091200; l=2590;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=33SF0/veD90uDe4YETP299mHx8kb4x8jcs6CllDeQpI=;
 b=Gi3E/SQJoeOrkVrCQ5d+YL7wt8Ek1ijy9pl1BnmSNFEoIm16PC64orBExCx9fMcUmmWdk2jT2
 ggJyStq+lOfBXrHmqBoprworSR7Yq4pXqM/mpAQMTcgeY6bgNUPaRlx
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

efi_pstore_read_func() parses the name from a 66 byte stack buffer. For
a name that fills the buffer, ucs2_as_utf8() writes no NUL, so sscanf()
can read past the buffer. Return -ENAMETOOLONG for such names and skip
them in efi_pstore_read(), so the enumeration continues.

Found by a static analysis tool.

Fixes: 5ee9c198a420 ("efi: Add support for using efivars as a pstore backend")
Fixes: 859748255b43 ("efi: pstore: Omit efivars caching EFI varstore access layer")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
Changes in v3:
- Return -ENAMETOOLONG and skip the name in efi_pstore_read(), so the
  enumeration continues (Sashiko, Priyank Rathod).
- v1: https://lore.kernel.org/all/20261213-kbug-l2405-v1-1-fc211ffdaace@illinois.edu/
- v2: https://lore.kernel.org/all/20261221-kbug-l2405-v2-1-cad4488f5af0@illinois.edu/

The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/firmware/efi/efi-pstore.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/firmware/efi/efi-pstore.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/firmware/efi/efi-pstore.c b/drivers/firmware/efi/efi-pstore.c
index a5db3534f0a6..69c3a7341991 100644
--- a/drivers/firmware/efi/efi-pstore.c
+++ b/drivers/firmware/efi/efi-pstore.c
@@ -90,6 +90,11 @@ static int efi_pstore_read_func(struct pstore_record *record,
 	unsigned int part;
 	u64 time;
 
+	/* Skip names that do not fit in name[] with their NUL */
+	if (ucs2_strnlen(varname, DUMP_NAME_LEN) == DUMP_NAME_LEN ||
+	    ucs2_utf8size(varname) >= DUMP_NAME_LEN)
+		return -ENAMETOOLONG;
+
 	ucs2_as_utf8(name, varname, DUMP_NAME_LEN);
 
 	if (sscanf(name, "dump-type%u-%u-%d-%llu-%c",
@@ -162,6 +167,7 @@ static ssize_t efi_pstore_read(struct pstore_record *record)
 	efi_guid_t guid = LINUX_EFI_CRASH_GUID;
 	unsigned long varname_size;
 	efi_status_t status;
+	int ret;
 
 	for (;;) {
 		/*
@@ -197,7 +203,9 @@ static ssize_t efi_pstore_read(struct pstore_record *record)
 		if (efi_guidcmp(guid, LINUX_EFI_CRASH_GUID))
 			continue;
 
-		return efi_pstore_read_func(record, varname);
+		ret = efi_pstore_read_func(record, varname);
+		if (ret != -ENAMETOOLONG)
+			return ret;
 	}
 }
 

---
base-commit: 7c756181175d50200be487affa905e973f6cbaf5
change-id: 20261213-kbug-l2405-f85e08c6cbbc

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>


