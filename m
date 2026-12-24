Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798115278;
	b=YFyi+MGG7M6x61d2xhcYczU7tVosdS7un5JvLGrzAQVCNc6XgcP+cKt2gO3Wt6GNKskX
	 R57AdRB4fenHX+K9t8NVnj3gCn4IenWq2b96Fp3h5FTPMoHwitBsPp+tYP3UZGM/ShKsf
	 maXLp9LJAZiBJoSRw0AYk8Prw6TSQUwtCDu648qDDUdgaHkuIGxzs9++x89CxExXCdYHu
	 XP0maAn0JS8t6wa5flmwd/m2sb171HlxU6Z3jJ0xhVIm5Yu3wleeQCopKpl3t4bYu1h3u
	 cY/qO+DVXMFP++ecYk/2dH21S8rC1sa5nd6ktUB99EMFs+UOX1OSEVDFzp5qdSH5+CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798115278;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3UZ82aDg9cnABDF6sQG6NUAt085RAUE5nz7W56CU1Aw=;
	b=p8wMganIV8c9A3n2JBSXYoytilSzx5fVxkzsdaSs8G2J2xXJLaNlFe1DmMNvIgnGI9Nl
	 cnWK1XbCuo/qzPuw05agOj6KIGZ7XIZCMYqq6srMm71x96ABHbZF6hhT2adm7wmm1v9SJ
	 2jHeLUphmk7+4VuvLQD5+le7/0rtiku+KAA2Qao1nXodV6c+BuXs7IVoVzE7BHaGHVFTW
	 3fGGOaKhxOacobTfeqa/Q+61187UJOuePXqoCcqVlbOy+OIbo/EdctUb0wrnMLPsFLhH4
	 lXtPL1o/SUC67thTEl/5B7pOB82hLXHr9+CIeOhjDS2SUDX4e53mXX2kFI244LnbRfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UnPBTNC9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 8AB03606A31A;
	Thu, 24 Dec 2026 12:27:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UnPBTNC9
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 8FF491F000D9;
	Thu, 24 Dec 2026 12:27:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798115278;
	bh=3UZ82aDg9cnABDF6sQG6NUAt085RAUE5nz7W56CU1Aw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UnPBTNC9FfNTacIN++dzqorBv3HumyLgIcawnUM7uIY+fIQhJrc+hx780w36tQthG
	 ioq0ka4UmBktHDFC5hskmPvPSvvQDMsW34T3Y6aFCQiolyiEt0+SBOGm4QZi4rkuDk
	 4RVCahdwOR22IJtZiaSVX9BD1CiO06Lnq2nFXExtni0pBU0uatlyCjsrMbNlcWWa+d
	 fhSP1M+xjExf7fcCgNmkV8nDEzYOMmJLfE9gFXNorFQBVmP16wco0hKXkGD5roMNU/
	 +6veOWH0GTjM2vZENow4iHcYIRv1Qp1q8LdFSCUoEDUuoEiUL5rhg4Sux/LCoicLIC
	 tWczSqagkbCWw==
Date: Thu, 24 Dec 2026 14:27:54 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: David Howells <dhowells@redhat.com>, Eric Biggers <ebiggers@kernel.org>,
	James Bottomley <James.Bottomley@hansenpartnership.com>,
	James Morris <jmorris@namei.org>, Jason Gunthorpe <jgg@ziepe.ca>,
	Mimi Zohar <zohar@linux.ibm.com>, Paul Moore <paul@paul-moore.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Stefan Berger <stefanb@linux.ibm.com>, linux-doc@vger.kernel.org,
	linux-efi@vger.kernel.org, linux-hardening@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
	x86@kernel.org
Subject: Re: [PATCH v4 00/10] tpm: vtpm_proxy: vTPM proxy driver refurbishment
Message-ID: <ay0PyrDg-mtS-eJM@kernel.org>
References: <20261224122500.2024904-1-jarkko@kernel.org>
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261224122500.2024904-1-jarkko@kernel.org>

On Thu, Dec 24, 2026 at 02:24:50PM +0200, Jarkko Sakkinen wrote:
> OVERVIEW
> ========
> 
> The first part contains only fixes to functional and performance
> regressions. The second part demonstrated one possible solution for
> initializing tpm_vtpm_proxy at boot time.
> 
> While developing a RISC-V SoC, which at FPGA preproduction phase,a TPM can
> run sometimes in machine mode, hosted by OpenSBI. Firmware uses then the
> Physical Memory Protection (PMP) registers to keep kernel away from
> accessing the TPM's private memory.

Sorry for the extra noise. My laptop battery literally died in the
middle of git send-email.

Br, Jarkko

