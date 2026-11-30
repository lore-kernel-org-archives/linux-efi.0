Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048307;
	b=YMNI2ezRbAgGwg2ZW+aW/jocNbdUcyBQP01yW3BBZzaNDlyI5iYP6qGzaImet/Urs/FR
	 K52iUSRUXA5mzkgOFkKBdaH7pcNKSSVlopk8ozz3/TkKiLlUrFTNiQG2W0coa7bQBwEYa
	 8Ygx3zYvNJDpP+2cD8oy5f8S683HNHo9iw18D+l68jnc3ygabOwV/wiDj96pkln7sPUXb
	 uSsXTgBiRrYI+ORNHsRbpBs+sro4hAf77AqfOk32Wv5YUeVSdrG34qVIHHelxA0gNz4iW
	 Rg60bM+zNmmHEelaOQEhrvc/qiFOQG0HuBO9NB+zCx2SDC+w/PY5JFoFXkSZGB5UAIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048307;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=FdouCXHjNQMEbwbwzmmyUCkGUK93j3cpuqmZT6XEfF4=;
	b=MUHgtL2jNZdiyfS145VLUOsauK94mnIYS0tZC5FI+h4jMUKsmQc4XbogjWAt+BxhXzHK
	 YHB8VAOW3OxoMr8PZPul+YCWc2meJqrn/g+z4F9Tsdil7TIuHIdQVMoFH5p7iIdVwPtNR
	 CknDqIbEJOoUZd1NWsfQeeNbPMqOG6XcM3xWSB/B88g/gkWrqIBKCqApdb1W2q/n68t3T
	 Vq2hL1e3Vs+/DMDJb6xubmESizGcx8PD2hOy6nwfTXwvv/QoiJoz7lt4mIeUC+aF/xAMV
	 2rpoU5xdMJ6iiNORUbxg3pk72vVOuuNU+ak8BUt126Vf5dhkO8PpcSZeyU8l7MvhzZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=rw2Ufyqv;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E396606A32A
	for <linux-efi@vger.kernel.org>; Mon, 30 Nov 2026 14:18:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E396606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=rw2Ufyqv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
	MIME-Version:Date:Message-ID:From:Reply-To;
	bh=FdouCXHjNQMEbwbwzmmyUCkGUK93j3cpuqmZT6XEfF4=; t=1796048306; x=2111408306; 
	b=rw2UfyqvnL6Klhl6bTzZpkVmp2bcvZTTDUi0vN57cuFp6Aod7mY4InsV0lLxI9UoM23XH3rmWQ0
	MwAFwmCPcriIz40MB7/ZKsW2+Ic7Mhukcd7R5/C5EZiT8FaKNh51XGw1V4T43G7KA7nRwtjhbKppT
	9h54W6CwTIiSIfHh0JJruMrxqQUFD3QYpTfHxhJ/voTniXe4NLIWp1nuZc2xMf7RbANQN3wRc3f20
	OhLLtG8wsIweQbINvogMdTXqcqu6Oe9FrBAur+Ta6btNlYnB4A6HQNhvbNc+DBJ3dC8XhepuIa5qX
	PyF+0nIWD55/IhivrQty8zkDj3Y4tCgF8xhw==;
Received: from [177.83.214.207] (helo=[192.168.0.51])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
	id 1xY2Cu-00000000Arw-35Yx;
	Mon, 30 Nov 2026 15:18:16 +0100
Message-ID: <e27e23c5-bccc-70c1-e085-801ba75be394@igalia.com>
Date: Mon, 30 Nov 2026 11:18:10 -0300
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.15.1
Subject: Re: [PATCH] efi: efibc: Optionally report panic as a reboot reason
Content-Language: en-US
To: Jeremy Compostella <jeremy.compostella@intel.com>, ardb@kernel.org
Cc: ilias.apalodimas@linaro.org, linux-efi@vger.kernel.org,
 matthew.k.gumbel@intel.com, kernel-dev@igalia.com, kernel@gpiccoli.net,
 kexec mailing list <kexec@lists.infradead.org>
References: <20261108003549.745697-1-gpiccoli@igalia.com>
 <87pkw9g4ol.fsf@jcompost-mobl.amr.corp.intel.com>
From: "Guilherme G. Piccoli" <gpiccoli@igalia.com>
In-Reply-To: <87pkw9g4ol.fsf@jcompost-mobl.amr.corp.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/11/2026 17:44, Jeremy Compostella wrote:
> It looks good to me.
> 
> "Guilherme G. Piccoli" <gpiccoli@igalia.com> writes:

Thanks Jeremy! Do you agree if we add an Acked-by from you? Or maybe
other tag if you prefer?

Ard, WDYT about this one? Very minimal compared to the previous approach heh
Is it OK from your perspective?

Thanks,


Guilherme
