Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796546230;
	b=OIZpHJxVj3hHLskb10omIKKbacWgdd6Hvq3aJrK/tzfWXJwH4eg4szRuX8bwvcxWMEgc
	 88maOET9Egllpn2IabFRMcRjNFoGdmm2bn7V6cNBU/zOC6l9hrLRezL7TE3dn1opyREtp
	 cjugS4eGYJHbVjLdl9WoiL+vobZryt0XP6MB1oNXUha58AbuECTsmO6Tr6fOglRhfTe5K
	 LWKSZYGR8Ha4XbpPH7FHlxabO+4H7Ya6O9NesKy3KWx4ou4ok/4wHN1U4YtdlVc2M2+nF
	 j5i2SygVcecIy3Ss1HsoAnrK3RpugY8qrE5xsFaAmurBi74PjctryzwRSU47I34ytuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796546230;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:To:
	 Cc:References:Subject:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=wSc8tfS/ytY1w44B/lpyuOhaGFFMqBOjwZy5ZO4RgRU=;
	b=hlnbUDWPtE0wsyQF7ex9sGS4NbxczKA05E8IX4Ddgsr7F9k3NFDJnTC8FkdjlMvpiSwX
	 28jZ3ZEbG4zedli/9EqDbgzuozJIyyfqeWGQPG1UmEoRpIkW3mY9QoT1ApAceaLFvJlr/
	 rVEOH3D0eZiIvAZJXSAVK1EA3lQErBhxptvJl8NmdaxoNnhyxcuPD7iYP79lh58MJ1E/Q
	 lHbg9367KlwaoQt0b3291rGiYo4ovRL7PWFAGiZy+YHvFqpe9J7D8K2YD9DfpBOEofciZ
	 +Sy3Msk4GTU5sMCs8niC4MPYEvI3B82Sy8W19JdeKmYvmU107mh0mlxYPCm++cZVsjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=dmP+aRns;
	arc=none smtp.remote-ip=212.227.17.12
Received: from mout.web.de (mout.web.de [212.227.17.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3665606A31F
	for <linux-efi@vger.kernel.org>; Sun,  6 Dec 2026 08:37:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3665606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=dmP+aRns
DKIM2-Signature:  i=1; m=1; t=1796546227;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGxpbnV4LWVmaUB2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:TCidBH8+FQtmthJNwP/GCHM4Md3N
   5I4SFEeTexVsliIQc9T794uIuOAorukHmrUnhoWujS8FChNsvJ7Z+hJuLKUtvYQKB1ywsJPeA43
   dj+NyC6ChlS20AvdMUOTc7+oDLs2BSZSeQsoHS9Psn9PiRztK7Zb+sLEl9hCsCPjI6cX0JABAd3
   qS1zaknXMfiediUJGyBTraeRkVkjrV1lE3jzTG2vTupP/+KeWlar2lp4QQ3s93qXT19sa9L4teh
   b4hbZDlKLU/DByMIo0hQJJrRsnEfkKSfXw0/bAE/kNMhdmNhUsdNmTcZxp/9zEKHLBEL1J/r7ow
   hnIwqFXNrEpb4A==;
Message-Instance:  m=1;
 h=sha256:
   D91T9eZ16t6Km+2XbhCj0kCg4iX47j5xmVHpkaxLq+8=:
   wcVMK4Sr0vwzIVjshXJqawgJssW6Al+RA0p15vW/xJ8=,
  sha512:
   a5oUkNSg5MWhaj7bDk4RjHmauH3lKwqmy7jVCT9w0sCOUFYsBpbZxBs4k4SMtFR1SnFCy0SAJ6Sw4nL9pX0urg==:
   N1IBQZuKT94T6mvEWC5xlw/IQHrE0MODgDukAYZnhG2WcMOC/NTKejYCOAiHaehDvWvsqVcd2Y3qmMGconUGXg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1796546217; x=1797151017; i=markus.elfring@web.de;
	bh=wSc8tfS/ytY1w44B/lpyuOhaGFFMqBOjwZy5ZO4RgRU=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=dmP+aRns4Vimf/bukIm4amGOeyq97972dZ5b5S+LxIdOEGvGfjx+bsu2MsYjoAiQ
	 YUMc2UlL0oVxvzF9pMuqJAZX5DYy8SsykrlZhsdP2ycvx9eDVNF2CRxsHlK7Qdc/P
	 s1ut/F6wj+4LIXDIc2t6HbC8V69fWsfJrFnxrOuOVEosLuUp6uZWFZ4dFHtDAR3Bj
	 JRpUU9x17Mqn05eeYwXCf9bolXWW2Js2dxnDeIR6UDg1jOOeGrtNNeuVUWJ6NSFdY
	 w0LDjDNe2zqWNxHaL/Rc9dQsxbbqQkRhJ/rnsRrA5oMF8eOl4LFq/1TSyYlnMyWPQ
	 PR8yBEOA8esXvgtZyQ==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb105
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1McIgY-1yAXsz23dU-00q7Ij; Sun, 06
 Dec 2026 09:36:57 +0100
Message-ID: <f029b3dd-359b-457d-b3c9-9da78b620de9@web.de>
Date: Sun, 6 Dec 2026 09:36:56 +0100
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: =?UTF-8?Q?Jo=C3=A3o_Guilherme_da_Silva_Freitas_Lima?=
 <joaoanandalima@gmail.com>, linux-efi@vger.kernel.org,
 Ard Biesheuvel <ardb@kernel.org>
Cc: LKML <linux-kernel@vger.kernel.org>, kernel-janitors@vger.kernel.org
References: <20261205184743.1195-1-joaoanandalima@gmail.com>
Subject: Re: [PATCH] efi: fix memory leak in efi_mem_reserve_iomem()
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261205184743.1195-1-joaoanandalima@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:HvnPNC3LKZCJMRqenM61BmA5o0Q7VRIwOuY64cJLweDlsdtGldo
 /pr6tm4THyPgTBCgV70t+3WMq4Cz+m6DiVAkRqvTH5X/Rml5A05eOFPCaI3DenCOktKmyLv
 AForU+pMfSq7Tc/RAVAQntlH2b5785JxHDSRB38yyTwSNCJQGl6/3SaO6sjDOm4RqvnyQkm
 E9lBG/IhgBXKuAlw9ixHQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:RSElpw/4sg0=;QwH+lijrLUR3kpTAQrtvMhF+Gsy
 ActxxnBYaKvm4oQzcZ7F2w9JZZFBKO3v+eVqj5VfdUPNshwqhNj+GU+oBLk711+zAX9WoDzgb
 xK1qHn9H11C5jKeqx3EbFKoqYi6SfvPH0csaNwMipVvgsJbJsU5TEpE5BrrStuJLnjAdpXWNR
 x2FKyUeC+T/VLDQloTOcYIwx3Xj+N7+YOMZEsiSAN9Lgg9eNwaZhHIyUtaRYpBhl8Oos/+ZSn
 NkdZ9F3cAAEeSesmxkCOgQ/cu4zhMFBgK5n/g+tkuPUz7okr8WWxklaFkOa8W1NNjJf8EA9/S
 R9aXMpybW1U2nMBHnwxDBzuXPrCkVwmc7+51tAmgbvV8pdrVARF08mgNG+zBBsVoaznX+ssJL
 h8BgO6CtO9fjiw+G8yvRXx28GQf3PKuIaszzyOtqMKAyalEQt9eVhfTN5FTseargP6pEMx0dk
 dg9+YmSNVLHk7GDgZlBJXVroHB5NYxRjeyX1eT3Xl6Qn4rU9Ycml7ZbE2oBUAOQ0har2NvSUl
 uwoTiE3G2/iPSirUmb2WPLCCWw6rVkSqRl+WCl/9ChUUU+w9G0/SL/sCnl7HsRGzGqJPDjTzI
 nJtVDQ6UTB4qm30S/dE/BJa30JtpPl/5Fd/kuz/DZkYjdZb1VZ0M4YXphfbv1y2FSoqYxC/yE
 pKeitcT9Nxf7nJzkarBFDguRj/jzCViENhMeBk56nrJG8g6wQCIZ87B73mWvylOXMu09CD6lM
 +DBVvCO7SxCeYrayhA/Uh6aiudWkoKcEQJznSbmmSp2v1mqh7TeOP3BOo+8G5DXR+dDBJjvqW
 VozNMDHOpo0z8s05c8sT7xaLCIUb7IxSL59ajcIuXAMBq/PcBHGzqYy0WSRLubMxOL1zYZo9F
 HaLz3GIuTPB9xl/ggdoA6hj3OUZo65BrEyGhxbvN5xQmJqt9/A2TCZz8Lt0xMM2vPAmn5kaXB
 MNMQP32mVOa1D4TOoeIUTeKXI02Af27cBFdxnUysNmQ4B4xIUpblaIjoEgvmrBPQhkhU3QyZH
 9Xqwl6OiwypIpSej5axImUnOQiWEUcC+dLY1KyTGv5jyL4RsMLdfmSHNLBkrSJe3MNoG5YQMa
 EgtrKFJD3p+evPwu7Pu9IiXo+ZBeMssDkRaklpCEzWvIGWO/tw+WIi9prVPTGyF9JfySi6m1l
 JnezbEDJJ1Al3/eI2LsKwj/7VyqEu1a7MMlKhf68Knc1+TWIJAy5790/d2Gw4T/1XqoOyRL+/
 gg7B7pxHSo+UjTJn5tg0/AyE+eBkwjaAUDx7dFN8ULd0KXUnO4ExdqR0NrmubVR4qcjfmt/Vh
 C0BuRgDxkN+/jGhwKC0DR+iUwhKtIFRUfbtrzfDQYd/+ULwVsPq9wae3F8ytqOnHp9XDR1rTA
 KMGpc+zUbr6Ii2Zmx3jEKvBWw/YVvgBtqnICwXr9fixtN0NUllEHvEpDcVooxEWheD4xOH+b/
 V4ap/Nw5NWu30jtcAZag/F5lJteTls6cXZEx9IDLfNCCvFawCSlOOoYWT+5wgyx/ACw32G+Tk
 xec9q4UL3Ux29n2P76UQx41uQEa35IaWKlUI1I4q5EcEfOAH9dyFtbb6ApphaLLJVBtt623dF
 B6TZ1fDVJuDz5YLZcJqnuFaUPUF/8QrCBqVHBFtDE5NpcCVAu2YiX5urkQI4VmyTuNFUGHjov
 Hzlf3gW573iKXJnf7k7qCeOvk1dLPRWnYbWCaqiqcYGnxY2s876w5mlxK/GRm+Zm1ny0r+Owk
 CGlGe5qBlA7ye7EurTE7ufPL9aaFWF5gpUd3+qzkmgOREr1YnMJs4C9U8ewDglNBJLdYeZRLA
 kH/UfQpnG3YRKGNSGpQDIw8mchx97Pz2MdZZfoZ7MoQcLoVMRVPpVNbHFcTuxgCRs62UWG3oZ
 8qP1VG54xCFjvFTA41PCUcrm+HjCgmpYWxS/RYAoq/plxdqTVSqMxsDBX8JEsPnL8X0h/XCnu
 oOn2tCuziV6DcEVflAl2DPPFaiBUuLYBap8juSOLuq5WWDVZTWlPUN2+XibMOQW4/AGLYhifS
 qSlpDVQ3/QJaxlnIFy7XcarIk3xa1yME7spTYLsmr3DA/QaDMsyGilKp3Em8gp5UYe0IBTibb
 tLdvoVJ2QCzmhba8d4FbL8ovFqlEtZU26KDOPdu4XfhCTZ6OsZrlbk88KmRjTtzc2TDhvkTIW
 VWv/wvJNAdZts3TrCdRtwxLSraRO8ug79vcv9cikpmL9vlI6XZlb95HP05CrKlWxreutH/nHC
 2Svu2wIKvr75gZtxX1TsZhI4zgseMnFWaYike7NWG0Jt3Z4XfxtUQ+BsT6C4WnVI0B53JRCpJ
 h/0phJzseTpnxOFpDD6McvbMMQOxVxuZ/+OqKBIoIlY4fdXD0Sx7vvKwQ4iEOTKQp3av3LuCG
 9+2hqBk7PbZhM7+WVHUyqGRIp7w6PGMkfWPZymrnKCLOrse78j0b4OjIIuNTpPPftZpwgzzoE
 +z/KfjBaiHb9axivMiPRya2Hr3NWvhDa5UuQIH7nG+eykDNpYQ5kpGhm529uaI0mBgZGU0fdy
 TRzLtJw2SyL8HIM+Dy3jnrCfuZe7S1Jr01kRydBeQCgixdn+4ih1JIayz7j7GXbFqrOX9NwX0
 IWiG0cXsVxa2tqz2MSm6L0zX+olyndCoTfHx9Vsy9R0p777pxwYy8iUxBPXdTFELZ1wKX2Awr
 R+5TVNdm3XasGxVpwfHT0E2RaCGiUZGs1Ompsv8SwMSdfKjY7OghZsTY9ELNAUAvvbWbbV2yN
 KL4Orc8wHMrq36Qtze1QxD0KQtILhGyJDoWWjPCpxUD9WM/C0AMLn8MY77BYMahIg4H0ogI6V
 XEximhj8UtC8Q6EQlIx41LDNKcxppJV+zdQvKIHcrsC179Tc6WGIwYyt3hDcpf0n7VMbwkgIK
 o6gbH2HDRuPZ2/gMAg+ApEkPjEIdpIMmS5ecEKCR2r+avyfDCxIP1oMf7bXiY439uH5SFCH60
 VJ51yx1AJQ7DNwLtdDMB0aQyVLxV86+oyloH5QR8gWj4xK0V4uisIDzcyYqdQ8AKGxVUEHsSI
 nm0FxFrkGLbZPHjwlp2Ayh/vVTClDH2xMfo7B+yPG/aV515hpAtrXIKeZ9t72tv2gFWVRgcRH
 fZIrvpTqpJHEFk+VhxvyecCIF/prjbmaHCgDJ3yfXjM6ES7W3+k+d9qOKYpgOswhPohO2+3C8
 HebZwTHItDBQfdqSn2C/e+pBWL8ZD3NRfDDR6GXr5s5uuYUE3Mogul8edJBLjhvrQu1ksnb2/
 u0SbHNauSFcGZ0Kj/vOLhgObkavljn0kBAdNoSYA/QY9jneaoPEPkSQvwT45ddXrEBhT6hwCB
 C6PQZ6nkO2zG7Mnvv9Ftok2oXQYsr/XYcdAB6OhGvnt4p5fLziXWDhL/e6amlH5g2cIEs2nPc
 V+5jwuPMtBRo0AbbIAtVqm1p+JLQ08/Wb+hMgoQtoclZdNkuHl1d5Y51typYA0gWZCdm53xl/
 2mDMSxF06XrypclZ2m+977S02cnqlJyLcRBZSKYPogW9iQ7Ton6Ew7Dlm6iuq9V1Re1O+pq0h
 Ysn8X7TiHiV+WWPhKK4sxT0koJBF+AUJ4V96L1LAoS/UL4qdRGjatI3iNNW9dSWpn2q1v9jx0
 IDTxOrBBA5Get3VFOBtdg2wj5AATFVWG18ewrkKRcOUGZ8ZorcV2s8RFeb2AaWLeFPSBUhJU0
 bSES6O9nHMbnePn0vKur23Ym94U7vWyNVQ+BFzJB2Z4OYHFLw0+V/vGJjObRmdonBntvfXisY
 yscS9UOvJ9IERzPPiAWVUUVrJ2khIZPNLICyRLe/S1ysT28tliopAbh1jDIJGCcrWjDObX87B
 n+VNG3vyuNhGs7MAWDeF6V5qqNuNcSxS06JtnVZu1m6g5id/jVu7V6McR13JIwkbfnBbJ3nPc
 ds5CgJBRNzhiyetNfVAbmojFpmGjH0TIiiBWddz7eRUyLCJp8Dzs6KI5Fae0dGBv+NzkRsrzs
 q7b5SfkAJoQ44PuaTE68lfPPb5pvPTcrjadvSQhyhSje1fJZ8ZH3nnErADXZd4bUsH1RE84Ia
 L7L0NHk7lkVUvYTzhNj5zZYpJ4bHHW9Ipfyyr6aIh8CyGK20bRsT2fhrr+fpOLTY0ut2sf+dG
 dI6XAdumKiOHcRoUc4mXdZZREEyeB6LAF3WduTAYjs86f/4jotmTvbQJ1PC4yCgS+mydhxHCJ
 7hxHEPJY27Q1XEamPTv7tVm/SjWBMyLTihwe0wt/Ld+//EGVlJl4jO4dnYvkZE+aUWvd13hdf
 mNqxXTWGin9gLjtFaVf2CqK/ocbYy+kO6I+IKtC6ETzfocW/j7D5MDDck/bW7dPjjFm8l7wIn
 EUsUNw6ziVMRO+WNlwKdWAcT9OJzFVrw6Ac8rjNOx+qwewyUodnHHZFab2Wpka+ttFpsl+7PY
 MGkSRNrPpoeDRRJLOxoSiRyKWZNNapGDxDjPqwO7nZ5gjB4xtWMxNHkLSKo6qMqnb3fj6qUbD
 FZqBU7ZXEKcwgVihUeqmVvlfx+5HWm516bTXKsDwbC56BXjeNJNZDMtUCccyLJ0wTYCQujvB3
 RvapoQ9HXwU4XbUU6p5IdjxHg8XGnUTZOFcSaP766c8YeltMD+kKKiv6xghexqo7KnrHkTieL
 XhCS246iMAQvPhreipM6Fh+3ylJrL41a1qfL/LKpAFtTNz1unStlISCZPYyhj/IDu5N09HoK0
 SI7IJBTxnNbcCMbd8Hb08YpFMBgA+X1SIRH7GjAXlS8J14i6YFgIAUcBmskfEQaFEgxPSzQDx
 QHY5f5c+riqyKOZGtTww512K/baKMeUwHhGs9nAA0hUS0E020oC+YpRNGQG8w21FU86GjaKJ7
 qpJnqNv377POoBIcPnIi8E+5JSRn4PZIebmtzVSAo+a/XiUKhVVsx8xLWIh/vTRUOXRH5o59V
 bEXRvXmgZGIb8fTPvRtLlhcnt73WnrbsiSPldROwANY6FZACZSpUjvyzUdGAtJev53fyWslZH
 rYhNcWYaz45EZGrxm7ImkAUHUGTWhckttUxGlnw7i6nhLHspZQBX++ILyJMm45YPhRYy/wOTt
 n9VJDemkduYUA8hijMcrfl6QZvaKSj7YzbdGDsBI9ygK6OjpCKflfqtv0k3HlHKZWs87/G9E1
 hhmPxINhNWIiqJripp5hu1IBtsNkEmt919bn9dvc85fCH4Z207pw7NX4IlUd4kByKfepkA7g/
 Erk9mG5mn5vaSjDEZ4YBU+YSC2IQDGJpxlTGcRHMZL/tpc9WMOb1vONQWMlkPDO1mgfJt7mhb
 1acqFDoECf8KewQmj0J+uUaCbnytwxEldxHcxa5uaSyAuS1kJHLYI/H8M6hRpRoIghViGvH14
 7nXQvtObntj7m5MMdfIwixGAqeywmxfzjU84IGzZ2m/4o22bua63ABC8WM5f/zBHrnTQcBygN
 91N6ukS418Ksz14eKqI3gxn9CCeb47FsvNyyuKKIhbGe2SKcjCfARhGjH/VaqvqBaOwiQFZHM
 pojwCtrXnwNVMJjhRAiD/oB/yHmG6nlVRPAOllckrVXqg3Jz8xXMnc57N0WATBPZqYvZadMcW
 IbvSiDRcJsIXBI2KkqW/pYH9IuijW8s5bhWWuNFsXCRLuBS4yH1ORDhUrNJfauXMaQ0yaKUbq
 hct9rtoa57ohghrqMwgPcZYTNLtwReCUwYFI3m7MRV3mh20bTbSMF3WVjrWGk+9Cqk3gG8zNk
 41uuCBiCch/lr24yGkZIMaupePnxoa0OZlpK5P0u+prghl0Aqno16ZdL834Chk1Cs50iNMs8u
 vJE7p1z+uObP8cNcE2KevJF9souMR55IdI3d8v8afzq8KXjb/aExHX2aM88ky7FNKMPGTMqG6
 GlG0KuH0ll/N2NWiP7OlM59wnGLJ+GeouAJZCpHz/L3odq+hYq5S+LwKhCNA6n7XQsXTQhMgc
 jG6SnPlPxMN7/t8GDFonIeXlEFT9nmzSJYaM1cncFoS1Js75VeD27SriJIanpzgPxqg9Du0UT
 ToqvCEBI9rcifRqlVgh3/ugbukSZ5RgpaQ569f2imZHtCGTeo57fpUyjXVzzBIfM21xIUSSiW
 h118/fEroU3Yl3jMUEF497UWXEjJ26HXEKBj8ZTXYmzLnD/AZ8fB59MxYWltYNcRKsa7U0MOL
 I4Crt+6iy9H41IU1Z0dmhYUPH5V7coXupRW2bPSvtpcmtqfk1VifvSfyqGk/3CZO+X44J2ol0
 acDVsV7tgDo72YG8k8dXu641oNqaOAGt2pkhozxouHEZU2UAJ64tbac3RFiH5MdZFUjTXWcxg
 LE9N0qIjtqg96Mr1872Hcv+DGFxu4K0QoaG1M04KgHnITGXxS5ekZOZyjngoac6cgTc8MnRDp
 XOMLfNk6FKurv3zbHlceMn0hTzRrfDq+KbASKbPIxtV1NIpiFh+ECZNcGoMZg799edvljSlsU
 3kGvkz0qnZ0YIw8ks3TCFKpTchAE7TpFVMnrJpnUXS1l7a3wjw9WGhxAnc1EwV8/6XNhKOn9X
 R/51fsARyzxEmIDbce5ACfMhlu3q/RxqXI6+ts1vp9DBrJyztXCmZtzPfgOeiAZxtlRLTS2uR
 O/kFABvsey6GuFf1qfclTiGH3vNpO432aI78M1EnNQgHSLaRMO0lZu8KRMV3aYFzvGhmfdjWn
 bTQuaJKzejbfcCqnXiRJ4rUjPUWga1YAMhujawcJ73WKcM+657rSO/Y9DuSJzk4vgEJOZ/DzL
 GFcIFp72v7aooHVh623nPjM+x0Cn8YTL54MfpwfJDf8ocFsxNXeAiU04hfHEZJLvu9SWRzmtX
 G5/PZEAM43EeSC6UW86+iPzr6mV9NITmwS8I7f1C2nXtogASXJ2yu83k35OkH3lioymHPzleD
 i38ekTrG4FgO45n1vwTwAYFgFLGh48J9K7po/aMbzx8ATN16Rj5jcBsKSE7ozYlN0t3BhrUVm
 k/ZXYZ2KwnvxQkZa8dKJimtE1SkYZ/KJpthk+xyccZuEYm/maRHoR8udN0yC1A7yfYxehtAqD
 dZCn5fB2WzApLLR5M5T0xkuXEhZcyOwDUhcvndoPcb71rI1OfHq5xseLDszMeBG2RuOuIzrdA
 QV97nhedAg6AdaqQg6M0lmJ6KhOZX8EMFXA4WehNvd3DQboYMwm6ADK5TkCpFhX9Rcf5vs9+7
 QYHTPQdxbYjeCesIszYYO+2YKjAmcDhfBddrc2+zrrF9bdNo4pXueczH+w3JzrV4q7lojWEU+
 Jn2GylCyBL6awLf4jMip449OVj/rLv7I5zCc0nVSeT3LBWqyXf0uE4ahaZHCZk8EKkXskfV/s
 4Pc=

> Hi efi subsystem,

Please take another look at information for the canonical patch format.
https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/Do=
cumentation/process/submitting-patches.rst?h=3Dv7.4-rc5#n640

Greetings are probably not needed there.


> I reading the code of efi.c and, is noted a small memory leak:
>
> In this line:
>
> 	ret =3D parent ? request_resource(parent, res) : 0;
>
> If ret =3D=3D 0, is success. But, if not is 0 (ret !=3D 0) ?	This patch =
added a verification=20
> to this case, removing res for evits a memory leak and return the ret.

Would an imperative wording approach be preferred for an improved change d=
escription?
https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/Do=
cumentation/process/submitting-patches.rst?h=3Dv7.4-rc5#n94

Would you like to add error detection and the corresponding exception hand=
ling
according to a failed request_resource() call in another function implemen=
tation?
https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/Do=
cumentation/process/coding-style.rst?h=3Dv7.4-rc5#n526

Regards,
Markus
