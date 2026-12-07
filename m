Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654461;
	b=IIOBn4nLG3XTdvs8yzah+Qz53UvsgPYVuMYB4KACPQxYja2LoydPqK8EphV6jwNxaQLc
	 SBbu5hBp+l8PTZO5ykh907ZpVJ5znLvkAq/Ddifzr5rJRi7DQx9IGRDDrh6TmwuhqUQyE
	 wG/SsCey0UE59L4NLyGoibjCwsz/pcL5NKgQKIpdzz0l77VTLAXhci2DS6xUA0IAWN+3U
	 Uvd3Rdv5JUKoQLak8Y1lYII5axeDfNxTT6o4Bo02HF41I1OqFfF9YZPfxhIR/i+VIQU8+
	 2ppFkCJpdXh566C/2Gm/sJS2+SAXDjyqbnGHfvWNp7RpGOeM0m2RzMi4IVYsJURh/mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654461;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=Fkw8nmDW0l/z8YeqtJzQZVpCA5v3nbw8oVe3ljFtyEI=;
	b=rQ/yHm2lj4jf8qT0SLL1I+l2X/TAV8pmu0IU6qUjWuT8S86vL2DJj296vvf60ccXNnzi
	 QGrs/maGZ8JSiQyFcP7jDrLwhC+B8JXzhZJ90hiqXttxjrb3S93XU3nsw9i+Ac8CGZU3e
	 hx9cVjtHC7SWfeNIrMMokz8Fdi5JE/5tc61pANM3lTv3St58yTiAmwqrhK4V9stn95dqF
	 3FvdKBdlb1YBhjHaHV4e02L4sESmLo7AVellCVGhuO10uxmtAeVn+eELHrspj7zNgUIN+
	 IZ4UmUHDvztk/ssmIMwGNvoQfe/TMnLoAMs5y5gO/S5tM9MWnd4Hk6XWoEH1YpongMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="l+OW4p/p";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3293D606A33B
	for <linux-efi@vger.kernel.org>; Mon,  7 Dec 2026 14:41:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l+OW4p/p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A06D1F00A14;
	Mon,  7 Dec 2026 14:41:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796654461;
	bh=Fkw8nmDW0l/z8YeqtJzQZVpCA5v3nbw8oVe3ljFtyEI=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=l+OW4p/pArCDLoGt+Q1aWPOkD81UVkDcxGrBZ4/T5S/CUeieQpD2tiGy5uk/XFmIw
	 skHhaEMTq2+idxVGSa5nEyUfaGnoaV2o9570k2/+heUZ7bmZEVsiL3/Bi5jIb1oLAx
	 /gaijOD3VZacq1lCEWGDKb/FXfOeOhjIXJIKGwi7ClO09fuOQJ6C/b17wnvoiRtQo1
	 FvmqnJKNRJpMgTp5LBPn63zst1bJWlDPeREm53UF7O3LSubpB3O+GiJGaDL6e/0E3r
	 eS+vvlIKyM5AbXS+VgnqcfdbJ+wfOVttP+QKtPrZr8pWsO9RVA3vr5sGx82i9mCJgV
	 sM2BPrLhf/mgA==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id E6E45198003A;
	Mon,  7 Dec 2026 09:40:58 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Mon, 07 Dec 2026 09:40:58 -0500
X-ME-Sender: <xms:ecUWawEp9Jdaw_uqSjkl51XbR4Gcc_yyNQJztjBoqv4ZoTJLyCelCQ>
    <xme:ecUWa0IvR5aHm4FOei2e3VVwLpoAsZkv1rONtnCBv5vGXSlnHn0YtX-eIqgUUuMkC
    AbJt4gDB3CYQSqm64qbHubhzXK0OHw241-qIQbi07hxcsX3ybINALBs>
X-ME-Proxy-Cause: dmFkZTGclIwm3FCXnEvCCqCaoK5Nrzv4JSEzJi+snMPAim73M9b9WvWksqBh8S0alTH+68
    pktPRutH82wQNESVWsmrV7PcQ31AVOQ0HCQ5qR9Fzl+epfLDPMyAJZZ7wNGx1G/eNC+1mj
    scq3mkjDX5MlaxgFOrmtbk/EFDbvBq0CAOPcc1+NXWiUI5Q4dMYcwIeloCTL1WK7oV9mFA
    44QtJevM1iNTH83D/oOBUbsC6JpYsQet9waKFdcrTPe2nXb3BHojtVsn3T0ycYtIzUaoJt
    y9/U5rq5VJXwVvPGlffJD4+DG67G+TltmjLUyEwl8ZzT7fgyZe0lklNnBAI7qZzH3+kMDX
    TUUPTE4mjOTNheB7j7bQTd6MU+aw248ImX21BAiYYkaKScEtOxjVMdM/DukbnKGrbiPmMV
    x2E9lRHhuTZQpbEu2htSeVJihYHv5jvanfM2/YCyQXI5+gZwrSEbgSs/k7azlr4Qqs7pN9
    Emyrkzf+N6aVBRtdKg37RmYYvyaNA12iAqia8TRhMA/0n0/TtkhAdce2mDmx3Op3f4sLwF
    /YKusQjgqeoEjyKrqmbfDIBWliPLHJRnCZUxF47p5F+s4iXjA0P1zgqIVy28qJ7Vw8eNax
    SgqK/gXDbtg5Ty+Zcn5qnDnA+DVFmpzCpuzrxoRIA2JR6f1ra7SS6k3cpbkw
X-ME-Proxy: <xmx:esUWa5Am8V8ulwRO_c7Cp7u0766bVFkgVQUHOVruSQXnGJbrr5Xr9Q>
    <xmx:esUWa_RO3dfR8Z-jN60nNURaRDGeeqyduWoCgy5QDF8x9rcSdD_wXA>
    <xmx:esUWa3pRe4mi8iIY6wm9kgCVVAhdUI70U_pD4RSk9t5ZmNCT-3Ztkg>
    <xmx:esUWaxzOvkeyT6W0zj-lrc7DboOsc0k69Qxot7fOmgXiy9tAxBq8mQ>
    <xmx:esUWa8LzDbHBV-KTmyksga3Evl-To-Ana-J1SCsCQb2TGxpfKP0nrcey>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 8D893F80096; Mon,  7 Dec 2026 09:40:57 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 07 Dec 2026 15:40:36 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: 
 =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig_=28The_Capable_Hub=29?= <u.kleine-koenig@baylibre.com>
Cc: "Ilias Apalodimas" <ilias.apalodimas@linaro.org>,
 linux-efi@vger.kernel.org
Message-Id: <be8419e0-10f7-44c9-b21f-1fd008cfd6fb@app.fastmail.com>
In-Reply-To: <20261207141105.707421-2-u.kleine-koenig@baylibre.com>
References: <20261207141105.707421-2-u.kleine-koenig@baylibre.com>
Subject: Re: [PATCH] efi: efi_embedded_fw.h: Don't include <linux/mod_devicetable.h>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable



On Mon, 7 Dec 2026, at 15:11, Uwe Kleine-K=C3=B6nig wrote:
> The consumers of <linux/efi_embedded_fw.h> get a definition of all
> *_device_id structures via <linux/mod_devicetable.h> despite only
> needing dmi_system_id:
>
> 	$ grep -Eho=20
> "\<(acpi_device_id|amba_id|ap_device_id|apr_device_id|auxiliary_device=
_id|bcma_device_id|ccw_device_id|cdx_device_id|coreboot_device_id|css_de=
vice_id|dfl_device_id|dmi_(device|system)_id|eisa_device_id|fsl_mc_devic=
e_id|hda_device_id|hid_device_id|hv_vmbus_device_id|i2c_device_id|i3c_de=
vice_id|ieee1394_device_id|input_device_id|ipack_device_id|isapnp_device=
_id|ishtp_device_id|mcb_device_id|mdio_device_id|mei_cl_device_id|mhi_de=
vice_id|mips_cdmm_device_id|of_device_id|parisc_device_id|pci_device_id|=
pci_epf_device_id|pcmcia_device_id|platform_device_id|pnp_(card_)?device=
_id|rio_device_id|rpmsg_device_id|sdio_device_id|sdw_device_id|serio_dev=
ice_id|slim_device_id|spi_device_id|spmi_device_id|ssam_device_id|ssb_de=
vice_id|tb_service_id|tee_client_device_id|typec_device_id|ulpi_device_i=
d|usb_device_id|vchiq_device_id|vio_device_id|virtio_device_id|wmi_devic=
e_id|x86_(cpu|device)_id|zorro_device_id|cpu_feature)\>"=20
> include/linux/efi_embedded_fw.h $(git grep -l efi_embedded_fw.h) | sor=
t=20
> | uniq -c
> 	      9 dmi_system_id
>
> So replace the include of <linux/mod_devicetable.h> by just
> <linux/device-id/dmi.h> which is a cheaper way to get dmi_system_id and
> gets us one step closer to remove <linux/mod_devicetable.h>
>
> Signed-off-by: Uwe Kleine-K=C3=B6nig <u.kleine-koenig@baylibre.com>
> ---
>  include/linux/efi_embedded_fw.h | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/include/linux/efi_embedded_fw.h b/include/linux/efi_embed=
ded_fw.h
> index a97a12bb2c9e..fb1f4b066e1e 100644
> --- a/include/linux/efi_embedded_fw.h
> +++ b/include/linux/efi_embedded_fw.h
> @@ -3,7 +3,7 @@
>  #define _LINUX_EFI_EMBEDDED_FW_H
>=20
>  #include <linux/list.h>
> -#include <linux/mod_devicetable.h>
> +#include <linux/device-id/dmi.h>
>=20
>  #define EFI_EMBEDDED_FW_PREFIX_LEN		8
>=20
>

Thanks, I'll queue this up for v7.5
