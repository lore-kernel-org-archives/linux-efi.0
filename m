Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798115106;
	b=1cadho39hVEl1ZpCm6L2Velf0SbrIPPNhHcG5E+DSVDTk6+slTByIWHos800q9IZbvg+
	 xDq096BXLK0v4aOlAVWjq7wxooeRnPwqQaOIb4+vSJlBsOCJIfwwrXnlgS2T6f65vRga6
	 aHIY3n0gV0JxSJdJ2d57nBVZ/oja22xOh625+RuKO2XrDlS3ZvYL0b6ZnoIRIbcV6UMLH
	 gzwidaHyZbPxx83WG2FhwR3EK3uucKlyhdrVO7dySpHhN9EXjaXqY2pQTlzU4HdxqlygO
	 1A86ThrTLOtI1aoibyrJwKfgE/iAvUUG/vSHy5zgDLrkD2s8/ybUe6ePL7J4Lmy/JFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798115106;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6O8rdKJf3LCvSAbJTYAt9lfc7HvT3fvlI020awCrSAM=;
	b=Fw19cGBCSxEkGbO43TZZ18/Yw/ci+n+uK4ZYA73vNytLHmoieGPfvVojPtR7NppaIzNY
	 NeXAb/kDF2y8onzlRYO8yHHGJn3NBYFA7FFG5jaqPPJn9Hoe9kvLneV2u53BjYmTkrAkK
	 sBSu3frCBs3k2Z5JCTKCUw0ZbHVLFSYmkMWrbeVxgVIiq8u492dQuRsqTo/NJYtL3xHZs
	 sFyaxb9BNO8h4oSDegPqwSmKDGOHfA4qzwGuPHSoiFkxQFG/LPhASEMOvJakogqWPqsaS
	 +EHWNjFmpf7LuCIffKqIpaALUhwA+4rpSPaEYqEcncy/rscNG6+qd7QweK18mIP4f3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a4CX3ZeQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 9909A606A31A;
	Thu, 24 Dec 2026 12:25:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a4CX3ZeQ
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id A9AED1F000DB;
	Thu, 24 Dec 2026 12:25:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798115106;
	bh=6O8rdKJf3LCvSAbJTYAt9lfc7HvT3fvlI020awCrSAM=;
	h=From:To:Cc:Subject:Date;
	b=a4CX3ZeQJiRMh0fTp3D1Knpu80ytqe6Fz5oK8ApnXYjx1AP1n9KnQ6huKE3z2+bww
	 YfG6M8DaQwzw63EUCDcCVTJViCqYIUD5cCsKz6ql5UswkxgjBpdErZu2VvQuqyhOdP
	 vHB0LFVrQ6Lq121ImsDuQcYfswh+prS23BksEzTO9LLNNEFsPRXsWAQyK8LpC5NIOk
	 Gc2QwE2wtu4bKcesbhiMaYLX9MPlHCw5WZ1hT/aNPjuVBFASczNPihKg+7lsnGAnGf
	 XO6LcnhM2Mt1HOTI+WVlo0VgPDZ5AkrHa3rh7vb0mRJsBRMDt3yIb32+0HugOv2W60
	 bUZGuNJgq8HDA==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Eric Biggers <ebiggers@kernel.org>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Paul Moore <paul@paul-moore.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Stefan Berger <stefanb@linux.ibm.com>,
	linux-doc@vger.kernel.org,
	linux-efi@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	x86@kernel.org
Subject: [PATCH v4 00/10] tpm: vtpm_proxy: vTPM proxy driver refurbishment
Date: Thu, 24 Dec 2026 14:24:50 +0200
Message-ID: <20261224122500.2024904-1-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

OVERVIEW
========

The first part contains only fixes to functional and performance
regressions. The second part demonstrated one possible solution for
initializing tpm_vtpm_proxy at boot time.

While developing a RISC-V SoC, which at FPGA preproduction phase,a TPM can
run sometimes in machine mode, hosted by OpenSBI. Firmware uses then the
Physical Memory Protection (PMP) registers to keep kernel away from
accessing the TPM's private memory.

BREAKDOWN
=========

  01    Use atomic bit operations on proxy_dev->state.
  02-04 Allow retries after -EFAULT, honor O_NONBLOCK in read() and
        report EPOLLOUT only while waiting for a response.
  05-06 Cancel pending proxy_dev->work on close and queue it only after
        copy_to_user() succeeds in vtpmx_ioc_new_dev().
  07    Wait for a response on proxy_dev->wq instead of polling.
  08-10 Register tpm0 before ima_init() on x86-64 (RFC).

CHANGES
=======

v4:
- Drop v3 patch 08. Using WQ_UNBOUND for tpm-vtpm did not reduce the
  median time to start eight vTPMs concurrently.
- Add RFC patches 08-10 to test IMA with a vTPM before mounting the
  root device.

v3:
- Retain the dedicated tpm-vtpm workqueue. As Sashiko pointed out,
  registrations waiting for userspace could exhaust the active slots on
  system_dfl_long_wq and stall unrelated work. Use alloc_workqueue()
  with WQ_UNBOUND so that registrations queued on the same CPU can run
  concurrently.

v2:
- Report EPOLLWRNORM alongside EPOLLOUT and wake pollers waiting only
  for POLLWRNORM when read() consumes a request.
- Return EPOLLERR alongside EPOLLHUP so that select() with only writefds
  set does not block indefinitely if tpm_chip_register() fails.
- Use wait_event_idle_timeout() so that khungtaskd does not report the
  sender as hung while waiting for a response. TPM2_CreatePrimary can
  take up to 300 seconds.

VERSIONS
========

[v3] https://lore.kernel.org/r/20261220174406.2545901-1-jarkko@kernel.org/
[v2] https://lore.kernel.org/r/20261220164551.1836126-1-jarkko@kernel.org/
[v1] https://lore.kernel.org/r/20261220155457.1497298-1-jarkko@kernel.org/

Cc: linux-doc@vger.kernel.org
Cc: linux-efi@vger.kernel.org
Cc: linux-hardening@vger.kernel.org
Cc: linux-integrity@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-riscv@lists.infradead.org
Cc: x86@kernel.org
Cc: David Howells <dhowells@redhat.com>
Cc: Eric Biggers <ebiggers@kernel.org>
Cc: James Bottomley <James.Bottomley@HansenPartnership.com>
Cc: James Morris <jmorris@namei.org>
Cc: Jarkko Sakkinen <jarkko@kernel.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Mimi Zohar <zohar@linux.ibm.com>
Cc: Paul Moore <paul@paul-moore.com>
Cc: "Serge E. Hallyn" <serge@hallyn.com>
Cc: Stefan Berger <stefanb@linux.ibm.com>

Jarkko Sakkinen (10):
  tpm: vtpm_proxy: Use atomic bit operations on proxy_dev->state
  tpm: vtpm_proxy: Allow /dev/vtpmx after -EFAULT
  tpm: vtpm_proxy: Honor O_NONBLOCK in vtpm_proxy_fops_read()
  tpm: vtpm_proxy: Gate EPOLLOUT on STATE_WAIT_RESPONSE_FLAG
  tpm: vtpm_proxy: Cancel proxy_dev->work instead of flushing it
  tpm: vtpm_proxy: Queue proxy_dev->work after copy_to_user()
  tpm: vtpm_proxy: Wait for the response in vtpm_proxy_tpm_op_send()
  efi/libstub: Install the LINUX_EFI_VTPM_GUID configuration table
  x86/efi: Reserve the pages allocated by efi_vtpm_proxy_load()
  tpm: vtpm_proxy: Register tpm0 synchronously in vtpm_module_init()

 Documentation/admin-guide/efi-stub.rst        |  29 +-
 arch/x86/platform/efi/efi.c                   |  64 +++
 drivers/char/tpm/Kconfig                      |  14 +
 drivers/char/tpm/tpm_vtpm_proxy.c             | 414 +++++++++++-------
 .../firmware/efi/libstub/efi-stub-helper.c    |  16 +
 drivers/firmware/efi/libstub/efistub.h        |   8 +
 drivers/firmware/efi/libstub/file.c           |  78 +++-
 drivers/firmware/efi/libstub/x86-stub.c       |  15 +
 include/linux/efi.h                           |  16 +
 9 files changed, 483 insertions(+), 171 deletions(-)


base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
--
2.47.3

