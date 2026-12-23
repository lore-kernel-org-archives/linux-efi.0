Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798063116;
	b=3oaNFRCnqgN6XMTlL9TscmNYKB92e49GzhGdFiRhDfYIArltUJ1gheEgJGwQ/UzUSA7d
	 v9KUKItDqS7cHhQ7TNiXkzWzYT25TKNcs9TSXA25azB4CDLKsXeEEdtSHwXdLonHQkrP7
	 XrLwPAljodG0juU2Vje+LYaXK1bTFBscvLlHLm9KV6XQ7gCfh5i/eOG7/zcNnATyisyxQ
	 fIZax4KmApmp5xO8zKJuPf8OFJ+oBKMsN8wsV1GngFbfH9KVrVtyQbIPHzb7ShapiAGII
	 adKoCknczfwh5k9dQ0Yv8N91vCQjCGnLypzjaWqFdLeiNrWtH6tHqSR+mifrXvA8BcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798063116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=xAkw1NdtZSwSDIwMkbZz9v8GvJAntDeIFWthTNRv9NI=;
	b=2dKzo4gjXITxtQk11CID8mdTitwvcGHGTU6s0O6fjjzJjcq/Y/MkIIiDSUaC/Ki3yetO
	 0skf4PrdWjOwn4R0x3AepJv0oCzhTsjV96obapcttlSHi4PIsRg+xnUUZlJ6edmwSDhIr
	 zLU9IVN+YiJ954MuYntlGTABrwXSjeccGCDOzEmlaRVeAHWxSDqp9bMmNcz3GiY7FNXt7
	 hM74YYtZ/UwpjHwF7UfxxhgWWA7P99Dk/uS0/WdByGTWdaBdwZOhZlWhVMPwPpqb7QUPP
	 /oNDEewbu2UTEIQ1sqWrATd2UFDpmZ2YZ0yRWrBIqkpwC9CBsfW1emfXEGVm/GXVnmA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="NBJgl/6Y";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA5F5606A31A
	for <linux-efi@vger.kernel.org>; Wed, 23 Dec 2026 21:58:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA5F5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NBJgl/6Y
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-9545d18b1bdso248418285a.0
        for <linux-efi@vger.kernel.org>; Wed, 23 Dec 2026 13:58:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798063114; cv=none;
        d=google.com; s=arc-20260327;
        b=OP07d2MSsLnWG0QziMvUba+1/aHnRbEFMw0bJgxYVe4QBDoRigMAx9X8txy807wjk6
         6UYRLIXz7+ff+x8Elwu3plOPZC/TlGn+k1vZ+MP1gaPhuIWHJZznUTdL2q2DOV8tpHGA
         V172ykwgKd70k0v8ShyNbr/8fzCCDjlRbQFQcIn7FTzfHDM3lr19ZRwGnc7lxJF/nIWH
         l1o+LgtV/QnIGny/aalXZcsAWCZzJWeg3xY4sbZ2qYDr7RGa5+vnLy9Hf0zI0Zrm5A7J
         RWvVr7ylCMrWhwYMPCXUPH50DBdFzX4ByTVqTnRFdeYPWaanDrD5M5UIwEkTIybaeyTO
         hCIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=xAkw1NdtZSwSDIwMkbZz9v8GvJAntDeIFWthTNRv9NI=;
        fh=94EFkkp172E/1i+Wpm9h/Ox8pQQX4ycSSRDgd/4xIuo=;
        b=ohz7S6FAMLUZUrqkktIDvlGVRsb0/mp2pWcqDOXAHPWq1hisqLYmBRprMWNC/ddKPT
         hDEO+kGqRrC7BkI/WKWb4+VwqjZWKLPmlT6PcouW+HOq6xLbmbvDDHR1+Q5rHrnb6rFs
         pwBBX4Btz547Wh5vbigPpWZZS5dlKIYEU2lipBCcGXH8PupkC+OaF4YDYShEmihHQfQW
         cisX4MeltB/8CzyKNtDhjLtl4w2ZCv5AfFVFCkuaALK2osR8hiB1eky09EskmBFGYbsW
         nJT4kqNJTExAYdxBKYFrLQhxNxLfXAgNCzrZRVs7dm1K6ykXpypHkYoSMwA6iJQquzBI
         ARbg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798063114; x=1798667914; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=xAkw1NdtZSwSDIwMkbZz9v8GvJAntDeIFWthTNRv9NI=;
        b=NBJgl/6YGw2AyxelfJ0nk7UdKNNrl/Zh1RVmpEb54mi9w3xZwRuQYVMUhxh+ww4wWz
         zOdAFin+u0TKR8Senk2fjaCXen3pdys+PLS1+4G1CMbo7eGTpIx1sYWB3fwQW43lqGEY
         YjVZgdsOvRt60wlNc9D8b3W7C/QWwniPdZrWrfmv/cQdG4qAA8OjI/EgNAKtwluMj25B
         4pMtAtBnlwdhIMKhncp2fp9eFjpNjJPmoFXUr3QHS5zKfcKJ8WWD+eJmNLoyvjsY5aLo
         fOYJbCqrDyG23l0ppgM3PqXCEoa5sjAks8Mpdh7Doy/2YyVWSaiEJSrQFD0pJs3XR3Za
         jVUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798063114; x=1798667914;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xAkw1NdtZSwSDIwMkbZz9v8GvJAntDeIFWthTNRv9NI=;
        b=MwaCj3oQyLFt8u0H9ZwQ/LaxB9j3TTPIFxd2LMgVFqPpRDy36F97bCk0xCisuShLKe
         KTltyFCE60MszSWK5MoVZhGcNKPSns7+T8fZfXc5Zp+QCm7K6OPPUmwocqLoUs0bTnw2
         DHi0618cZ+x9+HECYayl9IolXvm8JTGYGGGRmL8CpapKro4WBGsO5hW2YzLtobWOeXgy
         +il0XRz0Sr4tMIJwcki/zJ9Ggb0x/h87bRtLHOb3SUA+R3eBWog1lzxawZgpeiURE5kP
         zPq5F2p75JNJLwChy+E89ieSJXEIX2U9PNmP8e42nX5FY1cjTH9XedjCsu/lsueIDSW6
         7cWQ==
X-Gm-Message-State: AB4q+uFPr4AO36FIJnx4r8seY82MlJR34JZ3O6r0yYyOyyKFtjZGt8NE
	o/3Ib3ngnJ790yDgObt2yvImd9sidfzjR2sHVKRBHsIIu48YinyAgQDcXhmgNMhAGb3XNQZHAV3
	AHZWm++S0s/eOpjy6AFfcs1oc6WMbR3LsaR5SYng=
X-Gm-Gg: AZFdTZdn3lW/oai2jHP6QTzVx05hZuzbzHwrHKWCElMhFFIkP+pRUoRek/68vGTu2/I
	t7g9MmgGmPSYCgnzU7JgRL23nXDSN2LxpoccXEBCVKFUpQnRgDQCnjoZfVEqDgvLTYiQatUb62W
	k09Yx95NnYcj2Pu6AaiJhPMy8rOddh9JPpxe/oYs+SbpTjkdAhsZGSaKDRw/6zu34TNTM3isU7j
	myqSy5LicbNnE76JWfDJuM+wl4hEHjsAtOmyhOV5n46udPxtETJAVJWKxQ1UaYpV/VVG9tYDZAV
	tRNUbkl7zJWs3cuen6i/XsU2CA2X6iuTsMUJvGDpSt5CUaQd016RaH1RjpcQ/TkzQNN8B2FWtZc
	k/ceHayKADXoGURRmfSfA8hW9e4EHvdl1eP3IUw5OZ7OAMWpadk2ckfTK2QCOJEgWWAk2kRYxqW
	avOckBxisj/Vd90fPVMFgV0xpZAcjibOu8cQnV+S98zMywbQnRshDrmldb+VGskRTDRzDEWokvN
	HCipz05GuCtuGNDLg33SgIct0vyBmnv0M0Z74wzmjJWqf1yTXSNFr/+mhg7XQ==
X-Received: by 2002:a05:620a:4556:b0:955:5da4:5ecf with SMTP id
 af79cd13be357-9562a6c6051mr1241925285a.26.1798063114522; Wed, 23 Dec 2026
 13:58:34 -0800 (PST)
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: M G <innxrmxst@gmail.com>
Date: Wed, 23 Dec 2026 22:58:23 +0100
X-Gm-Features: Aa3M54qS86kDAkRLLYH5ZSM7kTEKFPtmwSOLjcFvHHPD-JLOj6nD4PqgKGrq03I
Message-ID: <CADCe1-kFdXhhgcS5FXz+yOH65yid_6raNxrCdGSLS6xJr0JmsA@mail.gmail.com>
Subject: x86/efi: runtime services fault after resume from hibernation
 (ThinkPad X1 Carbon Gen 11)
To: linux-efi@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

After resuming from hibernation, an EFI runtime call faults and the kernel
disables EFI runtime services until the next reboot. The log blames the
firmware, but I suspect that the EFI virtual address layout differs between
the kernel that loads the image and the restored kernel.

The analysis below was done with the help of an AI assistant, from the
v7.3.10 source and my logs. No kernel fix has been tested.

System
- Lenovo ThinkPad X1 Carbon Gen 11 (21HM), Core i7-1370P
- BIOS N3XET69W (1.44), Secure Boot off, Total Memory Encryption on
- Arch Linux, kernel 7.3.10-arch1-1, systemd 262.3, intel_iommu=on
- Swap file on LUKS + ext4
- Tainted by out-of-tree evdi and ipu6 modules. I have not yet reproduced
  this on an untainted kernel.

Steps
1. Cold boot, hibernate, power on, resume. The session is restored.
2. The fault below is logged, and /sys/firmware/efi/efivars is empty.

It happened on the first resume in all three sessions I checked:
- USB-C dock attached:     0xfffffffee5064514
- Booted without the dock: 0xfffffffee5464514 (two sessions)

In all three, the caller was iwlwifi, reading a UEFI variable during device
resume. The BIOS-e820 map was identical in the two sessions I compared, one
with the dock and one without.

The thread "Oops when returning from hibernation with changed thunderbolt
status" on this list has a similar fault, at 0xfffffffee7e64514.

Suspected cause
- efi_map_regions() assigns virtual addresses top-down over all mapped
  regions, including boot services regions, whose sizes vary between boots.
- The kernel that loads the hibernation image has already called
  SetVirtualAddressMap() with its own layout.
- The restored kernel gets its old efi_mm back. The hibernation header does
  not save or check the EFI layout.
- If the layouts differ, the runtime services pointers no longer match the
  page tables, and a call through them faults.

Evidence (resume without the dock)
- The fault address is a virtual address, although the message says "PA".
- In the restored kernel's runtime-map it is in a runtime services data
  region (type 6), which is mapped NX. The error code (0x11) matches an
  instruction fetch from a non-executable page.
- It is exactly 2 MB below 0xfffffffee5664514, which is inside the runtime
  services code region (type 5).
- "Freeing EFI boot services memory" was 89100K in one session and 88444K
  in another, so the boot services regions do vary.

Not confirmed: I have not captured the layout of the kernel that loads the
image, so the mismatch is inferred.

/sys/firmware/efi/runtime-map after the resume:
# idx type phys virt num_pages attribute
0 0xb 0xc0000000 0xfffffffef0000000 0x10000 0x8000000000000001
1 0x6 0x91800000 0xfffffffeef800000 0x800 0x800000000008000f
2 0x4 0x84e05000 0xfffffffee7605000 0x6efa 0x800000000008000f
3 0x4 0x84cb0000 0xfffffffee74b0000 0x145 0x800000000008000f
4 0x5 0x5baff000 0xfffffffee54ff000 0x200 0x800000000008000f
5 0x6 0x592ff000 0xfffffffee2cff000 0x2800 0x800000000008000f

Side effect and workaround
With runtime services disabled, systemd cannot store its HibernateLocation
EFI variable. A second hibernation in the same session was therefore not
resumed, and the session was lost. With resume= and resume_offset= on the
kernel command line, later resumes work. The fault itself remains.

Possible fix
Assign addresses to the runtime regions first and to the boot services
regions afterwards, so that the runtime addresses do not depend on the boot
services regions. This would need to check the region type rather than
EFI_MEMORY_RUNTIME, because the kernel also sets that attribute on reserved
boot services data. Would that be acceptable, or is there a better approach?

A similar diagnosis and patch were posted to LKML in July 2015.

I can test patches or collect more data.

Kernel log, resume without the dock (trimmed, timestamps removed):

------------[ cut here ]------------
[Firmware Bug]: Page fault caused by firmware at PA: 0xfffffffee5464514
WARNING: arch/x86/platform/efi/quirks.c:793 at
efi_crash_gracefully_on_page_fault+0x55/0xc0, CPU#9: kworker/u80:1/15
CPU: 9 UID: 0 PID: 15 Comm: kworker/u80:1 Tainted: G           OE
 7.3.10-arch1-1 #1 PREEMPT(full)
Tainted: [O]=OOT_MODULE, [E]=UNSIGNED_MODULE
Hardware name: LENOVO 21HMS1QJ00/21HMS1QJ00, BIOS N3XET69W (1.44 ) 11/16/2026
Workqueue: efi_runtime efi_call_rts
RIP: 0010:efi_crash_gracefully_on_page_fault+0x58/0xc0
RSP: 0000:ffffd41000147c78 EFLAGS: 00010046
RAX: ffffffffb52b7330 RBX: fffffffee5464514 RCX: 0000000000000000
RDX: ffffd41000000000 RSI: fffffffee5464514 RDI: ffffffffb4705b90
RBP: ffffd41000147d48 R08: ffffffffb2fb9c90 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000000 R12: 0000000000000011
R13: 0000000000000000 R14: ffffd41000147d48 R15: 0000000000000000
FS:  0000000000000000(0000) GS:ffff8ca7aa348000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: fffffffee5464514 CR3: 0000000100383002 CR4: 0000000000f72ef0
PKRU: 55555554
Call Trace:
 <TASK>
 page_fault_oops+0x7b/0x390
 ? search_module_extables+0x44/0x60
 ? search_bpf_extables+0x5d/0x80
 exc_page_fault+0x1d0/0x1e0
 asm_exc_page_fault+0x26/0x30
RIP: 0010:0xfffffffee5464514
RSP: 0000:ffffd41000147df8 EFLAGS: 00010286
RAX: ffff8c9840281200 RBX: ffffd41009053990 RCX: ffffffffc1b501e8
RDX: ffffd41009053a60 RSI: ffffffffc1b501e8 RDI: fffffffee5464514
RBP: ffffd41000147e30 R08: 0000000000000000 R09: ffffd41009053a30
R10: ffff8c9842771eb8 R11: fefefefefefefeff R12: ffff8c98400b8c00
R13: ffff8c984116d605 R14: 0000000000000004 R15: ffffffffb52b7330
 ? __efi_call+0x28/0x40
 ? use_temporary_mm+0x43/0xe0
 ? efi_call_rts+0x104/0x3c0
 ? process_one_work+0x1d8/0x3d0
 ? worker_thread+0x1b1/0x310
 ? __pfx_worker_thread+0x10/0x10
 ? kthread+0xe6/0x120
 ? __pfx_kthread+0x10/0x10
 ? ret_from_fork+0x2a9/0x340
 ? __pfx_kthread+0x10/0x10
 ? ret_from_fork_asm+0x1a/0x30
 </TASK>
---[ end trace 0000000000000000 ]---
efi: Froze efi_rts_wq and disabled EFI Runtime Services
efi_rts_work.status == EFI_ABORTED
WARNING: drivers/firmware/efi/runtime-wrappers.c:392 at
__efi_queue_work+0x127/0x130, CPU#6: kworker/u81:13/3007
Call Trace:
 <TASK>
 virt_efi_get_variable+0x72/0xc0
 iwl_uefi_get_variable.part.0+0x31/0xc0 [iwlwifi]
 iwl_uefi_get_verified_variable_guid+0x57/0x170 [iwlwifi]
 iwl_uefi_get_verified_variable+0x52/0x70 [iwlwifi]
 iwl_uefi_get_wbem+0x3b/0xf0 [iwlwifi]
 iwl_bios_get_wbem+0x29/0x50 [iwlwifi]
 iwl_mvm_lari_cfg+0x354/0x540 [iwlmvm]
 iwl_mvm_up+0x2c0/0xa30 [iwlmvm]
 __iwl_mvm_mac_start+0x69/0x180 [iwlmvm]
 iwl_mvm_mac_start+0x53/0x100 [iwlmvm]
 drv_start+0x48/0x110 [mac80211]
 ieee80211_reconfig+0x196/0x1e00 [mac80211]
 wiphy_resume+0x89/0x1a0 [cfg80211]
 dpm_run_callback+0x62/0x190
 device_resume+0x19c/0x2a0
 async_resume+0x21/0x30
 async_run_entry_fn+0x36/0x160
 process_one_work+0x1d8/0x3d0
 worker_thread+0x1b1/0x310
 kthread+0xe6/0x120
 ret_from_fork+0x2a9/0x340
 ret_from_fork_asm+0x1a/0x30
 </TASK>
---[ end trace 0000000000000000 ]---
efi: EFI Runtime Services are disabled!
