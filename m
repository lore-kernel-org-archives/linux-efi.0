Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795884981;
	b=rVkbJmOCTJxwxmgBYjG2IIkfFUeAoZq4ibDH2IVTPkpkG0uMZoXjfIbWejTiBSh4T842
	 0du2KH5H9X95btIHigTBf8GQ+HFdG51Op+65431buYiBm9hh0uGtZLiJWDvrXn5B5WyMt
	 yxw9SfXQ8W7vTbl3xho0llJkab/Jbk7EIhU8apXaJzLEhHv+5pHg2qjaTPqsCufPAO7sn
	 tnT725GEuHBFWD/8R2cuRDdTFw8xRtp/k/a53MENbGYFR3kvaqtSAf/5dTvBqVijHKxFy
	 EJMZ/phaVN+qL2XxeP5mZ1nj6qCS9BGjvUFwzYGCRu7la2no+uE7568vvTAQPiYABrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795884981;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Developer-Key:
	 X-Developer-Signature:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=2TWuhTdNMhFomWJeUOdAoUm5vSSYWtlPO8akN/rBCGE=;
	b=z9WUshnCkUJiAAw1pKWcL59/Lot9xngRcGJWcWXRggAD8n0ne75iWGsr2XNdrvvGWHLM
	 3b4x/KoRgw/GKD3eQMJFwVyrYK9qblOD7IFHjk2Mgz+T8N89317dur8kZitJQShLK+Hnn
	 yqjjJmwZIzgAxrxF/B+cxSjB8hMB3cq4HHajTHV0tPw3OpyzqmFsGWVAzpDL7QDcBC596
	 isdoKYZoKdTOPH9sAR7IiwkxLXxc3icpzdV43hPxCw0CG19fAh4fitvXxnooYtz84yxOK
	 kOt+PQBoj21tyCPFRiGrQaXUaxv2SUrzaLuEcdZ+QUl4nAO+K0xkfrb0PxBLnyOPS5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ardb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bANhSHj4;
	arc=none smtp.remote-ip=209.85.128.70
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com [209.85.128.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B448606A31C
	for <linux-efi@vger.kernel.org>; Sat, 28 Nov 2026 16:56:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B448606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ardb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bANhSHj4
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4a35e1d2dddso73976915e9.0
        for <linux-efi@vger.kernel.org>; Sat, 28 Nov 2026 08:56:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1795884980; x=1796489780; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2TWuhTdNMhFomWJeUOdAoUm5vSSYWtlPO8akN/rBCGE=;
        b=bANhSHj4Kb09nX/v+UT3kKKuUrYH/ML9NqoDM8zk9zQXiMSzXxSzDMQHZVybovWw2O
         pVFpW7yB/KyRZLTMooI6QVxSE+mj391DbHiVGrawhqIxgKKG3T+Z/coIc754d8QdI39r
         xyoFAFwyVh/vZkup1dEDr0JQJiCFZGV448p9N3OwXzxoe7DEEb2l2oEsyU9VF/owKqHR
         BcPvpm7ge4Wttb0YQB0BzwqVoFxqUGd98ZGrjCwuF7ATqzO9dyTKTYRUK+0J9Mh4P3ie
         qjHNDYJfHjHxDI6WyRgTezrHjmUv2d9ty3G6j6VtotOcv6uWV+aLiasHk70xf6BJcojl
         5U7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795884980; x=1796489780;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2TWuhTdNMhFomWJeUOdAoUm5vSSYWtlPO8akN/rBCGE=;
        b=vgtHAqfAGKBwOpmpgLJkEcVDINokYodrZqvIny6YNVmFuWLz/q3Q9eqgKDa6QaRhYo
         csduKr0UcLBpzyW2LdRIXV5Qpi0KPTthRanlLoPCUQ2PNp+r3dWoCh8Yt1NfCWafdaAJ
         2akJRkN58BGXWvJccPV/QcDFmz8MyLCZnkfYGYecQkZ0QcNvE6IOM7+6ALlGPt4xHBxc
         euwQp0sXy0rEjsc4n+djBybRwSZhtq4vDZZBHnmG4SDwL20bXQV+WMPYSLJYe2phFvop
         BhaGcM6FE9NuGQ+qawQeUCzL1r4oVS28BlSpa+bJkQ1cVZY/GY1xXPRqn92UEBasA/sR
         qwyg==
X-Gm-Message-State: APuU4Z/w3IT/O5F/nw9PiM9AQE5eC83eY8oTxOA0YGH3ggwP81RIsEd8
	TlJAOK5lWyw5cERTM1y3n4v9FZh2COAOJoZZrbit1a04MPWdxbzCfsgHOIj68Vzplh0KND4heA=
	=
X-Received: from wmfq8.prod.google.com ([2002:a05:600c:2e48:b0:4bb:5bb3:d156])
 (user=ardb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:600c:a087:b0:4a2:5267:3cd4
 with SMTP id 5b1f17b1804b1-4bb887c9fbamr598969445e9.3.1795884979654; Sat, 28
 Nov 2026 08:56:19 -0800 (PST)
Date: Sat, 28 Nov 2026 17:55:34 +0100
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Developer-Key: i=ardb@kernel.org; a=openpgp; fpr=F43D03328115A198C90016883D200E9CA6329909
X-Developer-Signature: v=1; a=openpgp-sha256; l=2865; i=ardb@kernel.org;
 h=from:subject; bh=t88k5/XXa+wkY+BkN2mfKpmvC6rnyTfllw24pi3vWe8=;
 b=owGbwMvMwCVmkMcZplerG8N4Wi2JIZubve1iaLHf3ms5N8KMd8qqRbKcrWg1YG7uPdC0p3Rfd
 bDZ16KOUhYGMS4GWTFFFoHZf9/tPD1RqtZ5lizMHFYmkCEMXJwCMJGZ2owMm1Y/uBT97MzsFT//
 5wsz3PV/ui5/vaFshmFp35P5/X2v4hj+yp3seb7UVZdNJqWxf7f4xZpld59E1O6UcsioeCcv2pb JDwA=
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261128165533.3285259-2-ardb+git@google.com>
Subject: [GIT PULL] EFI fixes for v7.4 #1
From: Ard Biesheuvel <ardb+git@google.com>
To: torvalds@linux-foundation.org
Cc: linux-efi@vger.kernel.org, Ard Biesheuvel <ardb@kernel.org>
Content-Type: text/plain; charset="UTF-8"

From: Ard Biesheuvel <ardb@kernel.org>

Hi Linus,

Please pull the EFI fixes below.


The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/efi/efi.git tags/efi-fixes-for-v7.4-1

for you to fetch changes up to e2b2ab0409f9725d9db4a3c1a9182329d46eeb42:

  Merge efi-pstore revert into efi/urgent (2026-11-27 23:34:57 +0100)

----------------------------------------------------------------
EFI fixes for v7.4 #1

- Mark some EFI config table types as unusable after kexec on x86.

- Revert a module parameter hack in efi-pstore.

- Use the right memory attributes for MMIO runtime regions on RISC-V.

- Fix a memory corruption issue when calling the Apple properties
  protocol from the x86 EFI stub.

- Other non-critical build and runtime fixes.

----------------------------------------------------------------
Ard Biesheuvel (11):
      efi/libstub: zboot: Round up image size to section alignment
      efi: Avoid weak references to arch-specific objects
      x86/efi: Disregard the INITRD and MEMATTR config tables after kexec
      efi/tpm: Allocate the event log from EFI loader data again
      efi/zboot: arm64: Add missing barrier after cache maintenance
      efi: Don't destroy runtime workqueue on efisubsys_init() failure
      efi: efivars: Don't dereference NULL __efivars in efivar_lock()
      efi: Statically initialize efivar_ops_nh
      efi/libstub: loongarch: Provide 64-bit integer shift helpers for 32-bit
      efi: pstore: Make pstore_disable parameter read-only again
      Merge efi-pstore revert into efi/urgent

Han Gao (1):
      riscv: efi: Map runtime MMIO with device attributes

Nicolas Brainez (1):
      efistub/x86: Fix the size type of the Apple properties protocol

zhangchujun (1):
      efivarfs: fix off-by-one in efivar_validate() variable name matching

 arch/riscv/kernel/efi.c                 |  2 +-
 arch/x86/platform/efi/efi.c             | 34 ++++++++++++++++++++++++++++
 arch/x86/platform/efi/quirks.c          |  4 ----
 drivers/firmware/efi/efi-init.c         |  5 +++--
 drivers/firmware/efi/efi-pstore.c       | 39 +++++----------------------------
 drivers/firmware/efi/efi.c              | 18 ++++++---------
 drivers/firmware/efi/libstub/Makefile   |  7 +++---
 drivers/firmware/efi/libstub/arm64.c    |  1 +
 drivers/firmware/efi/libstub/efistub.h  |  8 ++++---
 drivers/firmware/efi/libstub/tpm.c      |  2 +-
 drivers/firmware/efi/libstub/x86-stub.c |  4 ++--
 drivers/firmware/efi/libstub/zboot.lds  |  2 +-
 drivers/firmware/efi/vars.c             |  4 ++--
 fs/efivarfs/vars.c                      |  2 +-
 include/linux/efi.h                     |  3 +++
 15 files changed, 71 insertions(+), 64 deletions(-)
