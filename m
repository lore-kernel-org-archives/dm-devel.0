Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=157.161.4.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455812;
	b=ODiBxEqWDSKlj/3y1O5886+VsQLs515ZZTvpFs81iU+lD74OtOf3y0QtotkQD7xdYEbK
	 Kqc2GjX9giDGkEjLgUfq0J/WTuO8cDSCMgMgPq9sNTji1Nr1WM2WG6YKsx/Am6cxdWpbQ
	 pcR3B8mrZkR+wwo6wK7od4UyRs4RadL3eSB3lBlfCW5zdhx2JIXUY0nQ75uh8AyxGdKIM
	 NmV3kVSIiURiGWODIT5DPoBjc2OrfVc/4/mvIW1Y/Vfk3PfehoQ4aFk+cWkUMmhdd/gZu
	 NmuywwQSiM/+a+H0WA1otnpSgXDm/AbRqAgHr/lo5knUGnqw/VHEKCOf5fiCCGJVrcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455812;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Subject:Message-ID:
	 Organization:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=PhnENlJ7n/29ow9N0ZZb2HCLMAYG5jVEpBfAqGSIGUg=;
	b=juCHx6g6jVYYoL1/1qBIvE9kyXk251knabBmqBFEQH8F9egjPnDCUwWXIjrGP0dW9qNQ
	 bGjAbAUUfoeAgjEaMBjhJiYc5PTdcC/sWnj3dJ6Sa91yY6v1I0+3rfAdY+lH5cYS15Rr5
	 mGj9F5G1Sf1mAoJNw3N+VidSH3Lxx1pHRwWEaaW9Lan5JpnZz412LA6/E2DIZaPFjcDmZ
	 UQyVKRc7MXIwW1UY9m9a8+sfFqwUw/r46beQIQBg2+OJQGeJrxCO82eZI7m95XIFLSRYk
	 h6CEXFUKyLrBAIjhltforUaxSWGCy9PVnkqkiUDm8FdYAl/XNFeBu/CY5F/MgGAefPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=imp.ch;
	spf=pass smtp.mailfrom=imp.ch;
	dkim=pass header.d=imp.ch header.i=@imp.ch header.a=rsa-sha256 header.s=mail header.b=R582xkkz;
	arc=none smtp.remote-ip=157.161.4.18
Received: from thor.imp.ch (thor.imp.ch [157.161.4.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45116606A31F
	for <dm-devel@lists.linux.dev>; Mon, 28 Dec 2026 11:03:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45116606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=imp.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=imp.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=imp.ch header.i=@imp.ch header.a=rsa-sha256 header.s=mail header.b=R582xkkz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=imp.ch; s=mail;
	t=1798455809; bh=PfeG35aipN1CBbmVLCXcowPAfg4zFdJU7Y3NiL4piBE=;
	h=Date:From:To:Subject:From;
	b=R582xkkzH2+YGtG1P5Ql9YHW48PwAyXowQ29MUq4Nnsq6GbvSvSK+lENqoUq4GWwO
	 BA/cDt3HkkQp/t056jVDZ96GYQn8QU5Xd+5qxTzjgaUEGIQM0qGRD3X7ywae102IKE
	 61wZlqL8B8dFOlxPj5RLhdwNXdeZap4nWeYf8PA0=
Received: from go.imp.ch (go.imp.ch [IPv6:2001:4060:1:4133:f8d3:e3ff:fee7:5808])
	by thor.imp.ch (8.18.1/8.13.3) with ESMTPS id 6BSB3SKH039446
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO)
	for <dm-devel@lists.linux.dev>; Mon, 28 Dec 2026 12:03:29 +0100 (CET)
	(envelope-from benoit.panizzon@imp.ch)
Date: Mon, 28 Dec 2026 12:03:28 +0100
From: Benoit Panizzon <benoit.panizzon@imp.ch>
To: dm-devel@lists.linux.dev
Subject: lvm cache flushing complete cache after every reboot slowing
 system.
Message-ID: <20261228120328.61ef69f4@go.imp.ch>
Organization: ImproWare AG
X-Mailer: Claws Mail 4.3.1 (GTK 3.24.49; x86_64-pc-linux-gnu)
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hello World

I hope this is the correct list for this issue.

linux-lvm@redhat.com does not seem to exist anymore.

I found my exact issue described here:
https://linux-lvm.redhat.narkive.com/aiv7oIWi/cpy-sync-column-high-disk-act=
ivity-after-reboots

After every reboot, lvm is syncing all blocks from the cache device
back to the backing device slowing down the system significantly.

IMHO with caching set to writethrough this should never be necessary as
there are never any dirty blocks.

sda is the 'spinny disk'
sdb is an SSD

Could anyone give me a hint what I did wrong?

root@reddwarf:~# uname -a
Linux reddwarf 6.12.122+deb13-amd64 #1 SMP PREEMPT_DYNAMIC Debian 6.12.122-=
1 (2026-12-15) x86_64 GNU/Linux

root@reddwarf:~# dmsetup status
boot-boot: 0 2088960 linear=20
root-root: 0 917397504 cache 8 2751/128000 512 423209/913728 138754 111 159=
974 8761 0 17 293442 2 metadata2 writethrough 2 migration_threshold 4096 sm=
q 0 rw -=20
root-root_corig: 0 917397504 linear=20
root-ssd_cache_cpool_cdata: 0 467828736 linear=20
root-ssd_cache_cpool_cmeta: 0 1024000 linear=20

root@reddwarf:~# dmsetup ls --tree
boot-boot (254:0)
 =E2=94=94=E2=94=80 (8:3)
root-root (254:4)
 =E2=94=9C=E2=94=80root-root_corig (254:3)
 =E2=94=82  =E2=94=94=E2=94=80 (8:4)
 =E2=94=9C=E2=94=80root-ssd_cache_cpool_cdata (254:1)
 =E2=94=82  =E2=94=94=E2=94=80 (8:17)
 =E2=94=94=E2=94=80root-ssd_cache_cpool_cmeta (254:2)
    =E2=94=94=E2=94=80 (8:17)

root@reddwarf:~# dmsetup table
boot-boot: 0 2088960 linear 8:3 2048
root-root: 0 917397504 cache 254:2 254:1 254:3 512 2 metadata2 writethrough=
 smq 2 migration_threshold 4096
root-root_corig: 0 917397504 linear 8:4 2099200
root-ssd_cache_cpool_cdata: 0 467828736 linear 8:17 1026048
root-ssd_cache_cpool_cmeta: 0 1024000 linear 8:17 2048

root@reddwarf:~# pvs
  PV         VG   Fmt  Attr PSize    PFree =20
  /dev/sda3  boot lvm2 a--  1020.00m      0=20
  /dev/sda4  root lvm2 a--  <438.45g 524.00m
  /dev/sdb1  root lvm2 a--  <223.57g      0

root@reddwarf:~# vgs
  VG   #PV #LV #SN Attr   VSize    VFree =20
  boot   1   1   0 wz--n- 1020.00m      0=20
  root   2   1   0 wz--n- <662.02g 524.00m

root@reddwarf:~# lvs
  LV   VG   Attr       LSize    Pool              Origin       Data%  Meta%=
  Move Log Cpy%Sync Convert
  boot boot -wi-ao---- 1020.00m                                            =
                          =20
  root root Cwi-aoC--- <437.45g [ssd_cache_cpool] [root_corig] 46.32  2.15 =
           67.89

Hint - i first set up the cache with writeback and when I observed this
behavior switched to writethrough and waited for the cache to be
completely flushed. But issue still shows when rebooting.

Mit freundlichen Gr=C3=BCssen

-Beno=C3=AEt Panizzon-
--=20
I m p r o W a r e   A G    -    Leiter Commerce Kunden
______________________________________________________

Zurlindenstrasse 29             Tel  +41 61 826 93 00
CH-4133 Pratteln                Fax  +41 61 826 93 01
Schweiz                         Web  http://www.imp.ch
______________________________________________________
